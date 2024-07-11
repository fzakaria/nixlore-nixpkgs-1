From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] koboldcpp: use python3, fix cuda linkage, patch out unused flags, streamline callPackage args
Date: Thu, 11 Jul 2024 21:48:18 +0000
Message-ID: <325540.rc1674739479@nixpkgs.nixlore.dev>
In-Reply-To: <325540.patch.2da41055fea0@nixpkgs.nixlore.dev>
References: <325540@nixpkgs.nixlore.dev> <325540.patch.2da41055fea0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325540#discussion_r1674739479
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ko/koboldcpp/package.nix b/pkgs/by-name/ko/koboldcpp/package.nix
> @@ -106,14 +121,31 @@ effectiveStdenv.mkDerivation (finalAttrs: {
> [...]
> +        isx86_64
> +        isAarch64
> +        isLinux
> +        isDarwin
> +        ;
> +    in
> +    lib.concatStringsSep " " [
> +      (lib.optionalString isx86_64 "-march=x86-64")

I'm pretty sure this one is identical to the default behaviour either of the wrapper or of gcc/clang -> can be left out. At the very least, we should try to avoid doing what the wrapper already does
