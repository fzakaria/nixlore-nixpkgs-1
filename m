From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] koboldcpp: use python3, fix cuda linkage, patch out unused flags, streamline callPackage args
Date: Thu, 11 Jul 2024 18:06:49 +0000
Message-ID: <325540.rc1674449119@nixpkgs.nixlore.dev>
In-Reply-To: <325540.rc1674444651@nixpkgs.nixlore.dev>
References: <325540@nixpkgs.nixlore.dev> <325540.rc1674444651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325540#discussion_r1674449119
X-GitHub-Login: 4evy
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

I was basing that line (`ib.optionalString (isDarwin) "-mcpu=native"`) on: https://stackoverflow.com/a/72597669 *(I forgot to add a comment about this)*

But there is also: https://stackoverflow.com/a/69926065 so I would go with that instead
