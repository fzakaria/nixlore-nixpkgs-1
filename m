From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages: add support for native FreeBSD
Date: Fri, 17 May 2024 20:45:48 +0000
Message-ID: <311777.rc1605530584@nixpkgs.nixlore.dev>
In-Reply-To: <311777.patch.e49098e99d69@nixpkgs.nixlore.dev>
References: <311777@nixpkgs.nixlore.dev> <311777.patch.e49098e99d69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311777#discussion_r1605530584
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/compiler-rt/default.nix b/pkgs/development/compilers/llvm/common/compiler-rt/default.nix
> @@ -128,10 +128,15 @@ stdenv.mkDerivation ({
> [...]
>        --replace "#include <assert.h>" ""
>      substituteInPlace lib/builtins/cpu_model${lib.optionalString (lib.versionAtLeast version "18") "/x86"}.c \
>        --replace "#include <assert.h>" ""
> +  '' + lib.optionalString (useLLVM && !haveLibc && stdenv.hostPlatform.isFreeBSD) ''
> +    # As per above, but in FreeBSD assert is a macro and simply allowing it to be implicitly declared causes Issues!!!!!
> +    substituteInPlace lib/builtins/clear_cache.c lib/builtins/cpu_model.c \
> +      --replace "#include <assert.h>" "#define assert(e) ((e)?(void)0:__assert(__FUNCTION__,__FILE__,__LINE__,#e))"
>    '');

```suggestion
  '' + (if stdenv.hostPlatform.isFreeBSD then 
    # As per above, but in FreeBSD assert is a macro and simply allowing it to be implicitly declared causes Issues!!!!!
    ''
    substituteInPlace lib/builtins/clear_cache.c lib/builtins/cpu_model.c \
      --replace "#include <assert.h>" "#define assert(e) ((e)?(void)0:__assert(__FUNCTION__,__FILE__,__LINE__,#e))"
    '' else ''
    substituteInPlace lib/builtins/clear_cache.c \
      --replace "#include <assert.h>" ""
    substituteInPlace lib/builtins/cpu_model${lib.optionalString (lib.versionAtLeast version "18") "/x86"}.c \
      --replace "#include <assert.h>" ""
  ''));
```
Since this is within a `lib.optionalString (useLLVM && !haveLibc)`, I think this is clearer. Someday `nixfmt` will make that more obvious :).

Also, I like the comment in Nix not Bash so we can change it without causing rebuilds.
