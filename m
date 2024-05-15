From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/k3s: fix data corruption on shutdown
Date: Wed, 15 May 2024 22:49:40 +0000
Message-ID: <311971.rc1602341181@nixpkgs.nixlore.dev>
In-Reply-To: <311971.rc1601961824@nixpkgs.nixlore.dev>
References: <311971@nixpkgs.nixlore.dev> <311971.rc1601961824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311971#discussion_r1602341181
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

> I just made a very related [comment](https://github.com/NixOS/nixpkgs/issues/255783#issuecomment-2113157680) in #255783, however, I haven't really noticed data corruption so far.

Thanks.

> Do you have a setup where corruption on node shut down can be reproduced reliably and can share the config?

Unfortunately I don't have a reproducible solution for that.

> I would like to check if the combination of graceful node shutdown + patched local-storage-provisioner prevents data corruption.

I think, the graceful shutdown of containers on host shutdown makes sense to avoid data corruption of containers. I was trying to guarantee that. But even that, has to be tested too.

For now, I'll just close this naive PR.
