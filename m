From: "rorosen" <rorosen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3s: allow overriding go derivations
Date: Wed, 18 Dec 2024 19:56:08 +0000
Message-ID: <365896.rc1890766993@nixpkgs.nixlore.dev>
In-Reply-To: <365896.rc1890094786@nixpkgs.nixlore.dev>
References: <365896@nixpkgs.nixlore.dev> <365896.rc1890094786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365896#discussion_r1890766993
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/k3s/builder.nix b/pkgs/applications/networking/cluster/k3s/builder.nix
> @@ -261,67 +266,71 @@ let
> [...]
> -      popd
> -    '';
> -
> -    meta = baseMeta // {
> -      description = "Various binaries that get packaged into the final k3s binary";
> -    };
> -  };
> +  k3sBin =

I think the name is more fitting since this builds the k3s binary that can be invoked as server, agent, kubectl and so on. The former `k3sServer` isn't ideal, for example a user would have to override `k3sServer` to modify the build of the k3s agent.

However, the result of the derivation looks like multiple binaries due to all the symlinks that are created, what do you think about `k3sBinaries`?
