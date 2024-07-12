From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] koboldcpp: use python3, fix cuda linkage, patch out unused flags, streamline callPackage args
Date: Fri, 12 Jul 2024 14:53:50 +0000
Message-ID: <325540.rc1676059901@nixpkgs.nixlore.dev>
In-Reply-To: <325540.rc1674917673@nixpkgs.nixlore.dev>
References: <325540@nixpkgs.nixlore.dev> <325540.rc1674917673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325540#discussion_r1676059901
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ko/koboldcpp/package.nix b/pkgs/by-name/ko/koboldcpp/package.nix
> @@ -133,10 +149,26 @@ effectiveStdenv.mkDerivation (finalAttrs: {
>      runHook postInstall
>    '';
>  
> +  # `env.NIX_CFLAGS_COMPILE` is not respected by KoboldCpp, so the Makefile has to be manually patched

>  I had the mcpu set to apple-m1, but as you can see, it's absent.

Oh, these must just be the flags passed by the Makefile. The makefile passes these flags to cc-wrapper, and the cc-wrapper passes them to gcc/clang together with NIX_CFLAGS_COMPILE. I suppose you could inspect the final binary to see what kind of instructions it uses
