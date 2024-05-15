From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] duckstation: 0.1-6292 -> 0.1-6658
Date: Wed, 15 May 2024 13:17:12 +0000
Message-ID: <309064.rc1601631221@nixpkgs.nixlore.dev>
In-Reply-To: <309064.patch.9b1c6681273b@nixpkgs.nixlore.dev>
References: <309064@nixpkgs.nixlore.dev> <309064.patch.9b1c6681273b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309064#discussion_r1601631221
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/du/duckstation/package.nix b/pkgs/by-name/du/duckstation/package.nix
> @@ -1,35 +1,43 @@
> [...]
> +  stdenv,
> +  substituteAll,
> +  vulkan-loader,
> +  wayland,
>  }:
> -
> +let
> +  shaderc-patched = callPackage ./shaderc-patched.nix { };

Now no one can override `shaderc` without using `overrideAttrs` and modifying the `buildInputs` - something that would have been possible if you had used `finalAttrs.passthru.shaderc` as I suggested back then. However, that's not mandatory, and many packages work like this and probably barely anyone complains, so it's not too bad.
