From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv.mkDerivation: correct requiredSystemFeatures gccarch condition
Date: Mon, 19 May 2025 03:01:42 +0000
Message-ID: <403960.rc2094760435@nixpkgs.nixlore.dev>
In-Reply-To: <403960.patch.8571cc18d940@nixpkgs.nixlore.dev>
References: <403960@nixpkgs.nixlore.dev> <403960.patch.8571cc18d940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403960#discussion_r2094760435
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -528,11 +528,21 @@ let
> [...]
> +          //
> +            # TODO: remove platform condition
> +            # Our `aarch64-linux` has `{ arch = "armv8-a"; }` set by default
> +            # Enabling this check could be a breaking change as it requires to edit nix.conf
> +            # NixOS module already sets gccarch, unsure of nix installers and other distributions
> +            optionalAttrs
> +              (
> +                (stdenv.buildPlatform.isx86_64 || stdenv.buildPlatform.isLoongArch64)

I don't think we should be adding another arch to gate it. Instead we should check if the system is not aarch64 and does not have `gcc.arch == "armv8-a"` to get around that problem.
