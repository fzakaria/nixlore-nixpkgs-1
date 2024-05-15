From: "wrmilling" <wrmilling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/k3s: fix data corruption on shutdown
Date: Wed, 15 May 2024 19:43:28 +0000
Message-ID: <311971.rc1602162124@nixpkgs.nixlore.dev>
In-Reply-To: <311971.rc1601961824@nixpkgs.nixlore.dev>
References: <311971@nixpkgs.nixlore.dev> <311971.rc1601961824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311971#discussion_r1602162124
X-GitHub-Login: wrmilling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/k3s/default.nix b/nixos/modules/services/cluster/k3s/default.nix
> @@ -190,5 +190,25 @@ in
>          );
>        };
>      };
> +
> +    # K3s doesn't stop containers when service is stopped.
> +    # On host shutdown, containers are still running and needs to be stopped for avoiding data corruption.
> +    systemd.services.killall-k3s = {

> Which commands are you using currently? Anything special? Thoughts?

Automated reboots are handled by [a systemd timer check](https://github.com/wrmilling/nixos-configuration/blob/main/hosts/common/optional/reboot-required.nix) which will create a file at `/var/run/reboot-required` if a reboot is needed and [kured config](https://github.com/wrmilling/k3s-gitops/blob/main/kube-system/kured/kured.yaml#L47) checking that file on a schedule and rebooting via systemd if needed

Manual reboots, I run `kubectl drain $node --ignore-daemonsets --delete-emptydir-data` which will cordon and drain the node before rebooting via SSH. I also have to uncordon the node after its back up and I am ready to put workloads on it again. 

I don't mind having the default upstream provided killall as an optional addon for those that may want to use it, just comes down to documentation so that users know its limitations and possible examples for alternative solutions. I am not sure the main module needs to catch everyone's use case, there can be so many combinations of services and edge cases to try to catch.
