From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Move in-tree kernel modules to separate derivation output
Date: Fri, 25 Jul 2025 18:23:11 +0000
Message-ID: <423933.rc2231761887@nixpkgs.nixlore.dev>
In-Reply-To: <423933.patch.f71277d66db8@nixpkgs.nixlore.dev>
References: <423933@nixpkgs.nixlore.dev> <423933.patch.f71277d66db8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423933#discussion_r2231761887
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/manual-config.nix b/pkgs/os-specific/linux/kernel/manual-config.nix
> @@ -337,15 +338,27 @@ lib.makeOverridable (
> [...]
> -            "INSTALL_DTBS_PATH=$(out)/dtbs"
> +            "INSTALL_DTBS_PATH=${placeholder "out"}/dtbs"
>            ];
>  
> +        # We have a derivation output named "modules", but the kernel build
> +        # system consumes an environment variable named "modules", which
> +        # means a different thing, so we unset our definition here and
> +        # consume it later via __structuredAttrs.

This is inaccurate, since the kernel build system doesn’t actually care about `modules`, and since the current version no longer uses `__structuredAttrs` to restore the output. (But my suggested diff replaces this, anyway.)
