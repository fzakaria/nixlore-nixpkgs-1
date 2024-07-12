From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] koboldcpp: use python3, fix cuda linkage, patch out unused flags, streamline callPackage args
Date: Fri, 12 Jul 2024 14:25:14 +0000
Message-ID: <325540.rc1676008559@nixpkgs.nixlore.dev>
In-Reply-To: <325540.rc1674917673@nixpkgs.nixlore.dev>
References: <325540@nixpkgs.nixlore.dev> <325540.rc1674917673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325540#discussion_r1676008559
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ko/koboldcpp/package.nix b/pkgs/by-name/ko/koboldcpp/package.nix
> @@ -133,10 +149,26 @@ effectiveStdenv.mkDerivation (finalAttrs: {
>      runHook postInstall
>    '';
>  
> +  # `env.NIX_CFLAGS_COMPILE` is not respected by KoboldCpp, so the Makefile has to be manually patched

> `EDIT: Could this have been the effect of LLAMA_NATIVE=ON which sets march=native?`

Hmm? That's in the `CMakeLists.txt` we're using `Makefile`
