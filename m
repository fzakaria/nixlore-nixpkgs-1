From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] koboldcpp: use python3, fix cuda linkage, patch out unused flags, streamline callPackage args
Date: Thu, 11 Jul 2024 21:58:19 +0000
Message-ID: <325540.rc1674754338@nixpkgs.nixlore.dev>
In-Reply-To: <325540.rc1674444651@nixpkgs.nixlore.dev>
References: <325540@nixpkgs.nixlore.dev> <325540.rc1674444651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325540#discussion_r1674754338
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ko/koboldcpp/package.nix b/pkgs/by-name/ko/koboldcpp/package.nix
> @@ -106,14 +117,28 @@ effectiveStdenv.mkDerivation (finalAttrs: {
> [...]
> +      isDarwin = stdenv.hostPlatform.isDarwin;
> +      isLinux = stdenv.hostPlatform.isLinux;
> +    in
> +    lib.concatStringsSep " " [
> +      (lib.optionalString (isx86_64) "-march=x86-64")
> +      (lib.optionalString (isAarch64 && isLinux) "-march=armv8.7-a")
> +      (lib.optionalString (mtune != "") "-mtune=${mtune}")
> +      (lib.optionalString (isDarwin) "-mcpu=native")

I would guess that people in https://matrix.to/#/%23macos%3Anixos.org?via=nixos.org&via=matrix.org&via=nixos.dev must know why
