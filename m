From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests: pass thru pkgs when available
Date: Fri, 16 Aug 2024 14:02:27 +0000
Message-ID: <331873.rc1719889324@nixpkgs.nixlore.dev>
In-Reply-To: <331873@nixpkgs.nixlore.dev>
References: <331873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331873#discussion_r1719889324
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/testing/nodes.nix b/nixos/lib/testing/nodes.nix
> @@ -159,10 +160,11 @@ in
> [...]
> -      nixpkgs.pkgs = config.node.pkgs;
> -      imports = [ ../../modules/misc/nixpkgs/read-only.nix ];
> -    };
> +    defaults = mkMerge [
> +      (mkIf config.node.pkgsReadOnly {
> +        imports = [ ../../modules/misc/nixpkgs/read-only.nix ];
> +      })
> +    ];

Probably my suggestion was wrong. This undoes the optimization for tests that have `node.pkgsReadOnly = true;`; the opposite of your intent.
I think you can just revert this chunk, ie leave `nodes.nix` as is.
