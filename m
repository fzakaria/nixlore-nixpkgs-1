From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] m1n1: init at 1.4.21
Date: Sun, 20 Jul 2025 17:36:09 +0000
Message-ID: <420888.rc2217897479@nixpkgs.nixlore.dev>
In-Reply-To: <420888.rc2217871868@nixpkgs.nixlore.dev>
References: <420888@nixpkgs.nixlore.dev> <420888.rc2217871868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420888#discussion_r2217897479
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/m1/m1n1/package.nix b/pkgs/by-name/m1/m1n1/package.nix
> @@ -0,0 +1,81 @@
> [...]
> +    changelog = "https://github.com/AsahiLinux/m1n1/releases/tag/${finalAttrs.src.tag}";
> +    license = with lib.licenses; [
> +      # m1n1 embeds several libraries, all of which cannot be
> +      # unvendored easily.
> +
> +      # m1n1, minlzma, musl-libc
> +      mit
> +      # libfdt: dual BSD2 and GPL-2-or-later

Package sources aren't guaranteed to be present on Nix store are they? Correct me if I'm wrong but the source's derivation only has the instructions to create the source, and the derivation for the package itself as the source derivation as a `inputDrvs`

The final binary uses these libraries, so they need to have attribution in some form because Nix's typical mechanisms don't apply here.
