From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/xen: refactor dom0 configuration
Date: Sun, 08 Sep 2024 21:41:04 +0000
Message-ID: <324911.rc1749367318@nixpkgs.nixlore.dev>
In-Reply-To: <324911.rc1749353086@nixpkgs.nixlore.dev>
References: <324911@nixpkgs.nixlore.dev> <324911.rc1749353086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324911#discussion_r1749367318
X-GitHub-Login: SigmaSquadron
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

The script is now stored in a separate file.
