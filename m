From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] koboldcpp: use python3, fix cuda linkage, patch out unused flags, streamline callPackage args
Date: Thu, 11 Jul 2024 21:55:21 +0000
Message-ID: <325540.rc1674751466@nixpkgs.nixlore.dev>
In-Reply-To: <325540.patch.2da41055fea0@nixpkgs.nixlore.dev>
References: <325540@nixpkgs.nixlore.dev> <325540.patch.2da41055fea0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325540#discussion_r1674751466
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ko/koboldcpp/package.nix b/pkgs/by-name/ko/koboldcpp/package.nix
> @@ -106,14 +119,31 @@ effectiveStdenv.mkDerivation (finalAttrs: {
> [...]
> +        ;
> +    in
> +    lib.concatStringsSep " " [
> +      (lib.optionalString isx86_64 "-march=x86-64")
> +      (lib.optionalString (isAarch64 && isLinux) "-march=armv8.7-a")
> +      (lib.optionalString (mtune != "") "-mtune=${mtune}")
> +      # https://stackoverflow.com/a/69926065
> +      (lib.optionalString isDarwin "-mcpu=apple-m1")

Similarly, if it's important to provide a build targetting specifically this instruction set maybe we could expose in a custom attribute, but ignoring the hostPlatform configuration is a default that would require some justification. Does the build fail without this flag? Is there a verifiable difference in the performance with and without this flag?

Thanks
