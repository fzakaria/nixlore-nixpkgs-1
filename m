From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] koboldcpp: use python3, fix cuda linkage, patch out unused flags, streamline callPackage args
Date: Thu, 11 Jul 2024 21:53:24 +0000
Message-ID: <325540.rc1674748488@nixpkgs.nixlore.dev>
In-Reply-To: <325540.patch.2da41055fea0@nixpkgs.nixlore.dev>
References: <325540@nixpkgs.nixlore.dev> <325540.patch.2da41055fea0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325540#discussion_r1674748488
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ko/koboldcpp/package.nix b/pkgs/by-name/ko/koboldcpp/package.nix
> @@ -106,14 +119,31 @@ effectiveStdenv.mkDerivation (finalAttrs: {
> [...]
> +        isLinux
> +        isDarwin
> +        ;
> +    in
> +    lib.concatStringsSep " " [
> +      (lib.optionalString isx86_64 "-march=x86-64")
> +      (lib.optionalString (isAarch64 && isLinux) "-march=armv8.7-a")
> +      (lib.optionalString (mtune != "") "-mtune=${mtune}")

This is set to `""` by default, so it's not actually used in the package set. If the user wishes to reconfigure this, they can use `.override = { stdenv = myCustomStdenv; }` or `.overrideAttrs (oldAttrs: { NIX_CFLAGS_COMPILE = ... ; })`
