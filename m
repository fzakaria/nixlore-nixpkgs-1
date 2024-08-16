From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests: pass thru pkgs when available
Date: Fri, 16 Aug 2024 16:12:01 +0000
Message-ID: <331873.rc1720045734@nixpkgs.nixlore.dev>
In-Reply-To: <331873.rc1719889324@nixpkgs.nixlore.dev>
References: <331873@nixpkgs.nixlore.dev> <331873.rc1719889324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331873#discussion_r1720045734
X-GitHub-Login: RossComputerGuy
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

Alright, reverted.
