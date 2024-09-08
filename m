From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/xen: refactor dom0 configuration
Date: Sun, 08 Sep 2024 20:42:36 +0000
Message-ID: <324911.rc1749353086@nixpkgs.nixlore.dev>
In-Reply-To: <324911.patch.9e5f77a3e27f@nixpkgs.nixlore.dev>
References: <324911@nixpkgs.nixlore.dev> <324911.patch.9e5f77a3e27f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324911#discussion_r1749353086
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/xen-dom0.nix b/nixos/modules/virtualisation/xen-dom0.nix
> @@ -1,213 +1,907 @@
> [...]
> +            diffutils
> +          ]
> +        );
> +
> +      runtimeEnv = {
> +        efiMountPoint = config.boot.loader.efi.efiSysMountPoint;
> +      };
> +      text =

Could this be a separate `.bash` file that is referenced from the Nix file? I think it would be more readable. The Nix comments could just be Bash comments; I don’t think avoiding rebuilds for that is worth enough to keep this as one huge string literal.
