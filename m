From: "MinerSebas" <MinerSebas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/dufs: init module
Date: Wed, 28 May 2025 14:29:50 +0000
Message-ID: <400582.rc2112067092@nixpkgs.nixlore.dev>
In-Reply-To: <400582.patch.fab3444527c4@nixpkgs.nixlore.dev>
References: <400582@nixpkgs.nixlore.dev> <400582.patch.fab3444527c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400582#discussion_r2112067092
X-GitHub-Login: MinerSebas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/dufs.nix b/nixos/modules/services/misc/dufs.nix
> @@ -0,0 +1,227 @@
> [...]
> +            default = [ ];
> +            example = lib.literalExpression ''
> +              [
> +                "user:pass@/dir1:rw,/dir2"
> +                "@/dir3"
> +              ]
> +            '';
> +          };

This option will allow passwords to be world readable in the nix store.

At minimum, the option should mention the support for hashed passwords https://github.com/sigoden/dufs#hashed-password.

But a better solution to create a separate option for an auth file location, which the service uses to populate the `DUFS_AUTH` environment variable.
