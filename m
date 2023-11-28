From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libserdes: link with libc++ libc++abi; fix darwin build
Date: Tue, 28 Nov 2023 14:12:48 +0000
Message-ID: <270605.rc1407827811@nixpkgs.nixlore.dev>
In-Reply-To: <270605.rc1407788251@nixpkgs.nixlore.dev>
References: <270605@nixpkgs.nixlore.dev> <270605.rc1407788251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270605#discussion_r1407827811
X-GitHub-Login: ghost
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

no. I thought what i have is better as the issue is related to libcxx needing the additional abi lib. isClang seems correlated but the cause was in libcxx. it's possible to have a null libcxx on clang. eg:

```
nix-repl> builtins.currentSystem
"x86_64-linux"
nix-repl> clang16Stdenv.cc.libcxx
null
nix-repl> clang16Stdenv.cc.isClang
true
```
