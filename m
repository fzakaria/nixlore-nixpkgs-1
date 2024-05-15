From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/k3s: fix data corruption on shutdown
Date: Wed, 15 May 2024 22:40:24 +0000
Message-ID: <311971.rc1602334889@nixpkgs.nixlore.dev>
In-Reply-To: <311971.rc1601961824@nixpkgs.nixlore.dev>
References: <311971@nixpkgs.nixlore.dev> <311971.rc1601961824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311971#discussion_r1602334889
X-GitHub-Login: superherointj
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

> I don't mind having the default upstream provided killall as an optional addon for those that may want to use it, just comes down to documentation so that users know its limitations and possible examples for alternative solutions.

As it is now, it seems `killall` script would not be useful. Because it is not a graceful shutdown. And it would be already equal to what already is happening.

> I am not sure the main module needs to catch everyone's use case, there can be so many combinations of services and edge cases to try to catch.

The other abstractions (k3s-node, k3s-cluster) I talked about are new abstractions, new NixOS modules, for facilitating the configuration of services, it's unrelated to current k3s module. No changes to current K3s module would happen. I'm not advocating expansion of K3s module for services. Also, I did not properly convey how it works. Only commented because the Calico solution likely should be part of that and not the K3s module. (Considering the layers of abstractions.) But that is another topic unrelated to this.

The containers not going through a graceful shutdown on host shutdown, I think, could still be solved at the NixOS module because it is a fundamental function that seems to be causing the data corruption.

Atm I no longer plan of tackling this problem, since the proposed solution came short and was naive. And I don't have a proper solution atm.
