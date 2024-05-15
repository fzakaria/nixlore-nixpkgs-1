From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/k3s: fix data corruption on shutdown
Date: Wed, 15 May 2024 18:59:40 +0000
Message-ID: <311971.rc1602117023@nixpkgs.nixlore.dev>
In-Reply-To: <311971.rc1601961824@nixpkgs.nixlore.dev>
References: <311971@nixpkgs.nixlore.dev> <311971.rc1601961824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311971#discussion_r1602117023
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

> In addition to flannel, the killall script also expects the default location of the data/storage directories, the default integrated containerd runtime and possibly more default values. I agree that running it on shutdown should be optional.

The data corruption problem after shutdown exist, I've experienced it myself and a couple of times (at different moments), usually after reboots/shutdown.

I'm seeking a solution that users aren't going to suffer from corruption/data loss by default. It seems, to avoid data loss/corruption is necessary to gracefully stop containers before shutdown. If a solution to gracefully stop containers before shutdown is known, it should be applied by default IMO. But then, if someone wants to overwrite this behavior I agree this should be possible.

As the script is not gracefully stopping containers then, some other solution is necessary. So I'm marking this as draft for now.
