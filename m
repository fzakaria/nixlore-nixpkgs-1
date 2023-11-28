From: "liff" <liff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libserdes: link with libc++ libc++abi; fix darwin build
Date: Tue, 28 Nov 2023 14:06:54 +0000
Message-ID: <270605.rc1407819468@nixpkgs.nixlore.dev>
In-Reply-To: <270605.rc1407788251@nixpkgs.nixlore.dev>
References: <270605@nixpkgs.nixlore.dev> <270605.rc1407788251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270605#discussion_r1407819468
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libserdes/default.nix b/pkgs/development/libraries/libserdes/default.nix
> @@ -39,6 +39,9 @@ stdenv.mkDerivation rec {
>  
>    postPatch = ''
>      patchShebangs configure lds-gen.pl
> +  '' + lib.optionalString (stdenv.cc.libcxx != null) ''
> +    substituteInPlace src-cpp/Makefile \
> +      --replace "LIBS += -lstdc++" "LIBS += -lc++ -l${stdenv.cc.libcxx.cxxabi.libName}"

Do you think `stdenv.cc.isClang` would be a better condition to use then, instead of the null check?
