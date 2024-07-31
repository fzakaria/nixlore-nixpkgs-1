From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages: improve gcc compatibility
Date: Wed, 31 Jul 2024 09:46:27 +0000
Message-ID: <330316.rc1698229009@nixpkgs.nixlore.dev>
In-Reply-To: <330316.rc1694914368@nixpkgs.nixlore.dev>
References: <330316@nixpkgs.nixlore.dev> <330316.rc1694914368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330316#discussion_r1698229009
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/default.nix b/pkgs/development/compilers/llvm/common/default.nix
> @@ -436,10 +436,16 @@ let
> [...]
> +              "-Wno-unused-private-field"
> +              "-Wno-implicit-function-declaration"
> +            ];
>            nixSupport.cc-ldflags = lib.optionals (
>              !stdenv.targetPlatform.isWasm && !stdenv.targetPlatform.isFreeBSD
> -          ) [ "-L${targetLlvmLibraries.libunwind}/lib" ];
> +          ) [ "-L${targetLlvmLibraries.libunwind}/lib" ]
> +            ++ lib.optional (lib.versionAtLeast metadata.release_version "17") "--undefined-version";

> These are actually marked as errors by default by Clang, we disable them so we can actually build packages and not have a million PR's.

this is incorrect. unused-function and unused-private-field are not errors and the warnings appear to be off by default. i had to add the flag `-Wunused` to enable them, and then they are only warnings and one needs to add `-Werror` for errors.

so it seems to me that this is the problem with packages specifying  `-Werror`.

this change is misrepresented and lacking in context, not to mention that gcc with -Wunused will also warn about unused functions.

source:
```c++
#include <stdio.h>

class Foo {

public:
    Foo() {};

    void hello(void) { printf("hello %p\n", this); };

private:
    int v;
};

static void print(const char *msg) { printf("%s\n", msg); }

int main(void)
{
    Foo f;
    f.hello();
    return 0;
}
```
i wrote a basic c and c++ tester and compiled with clang 18 and gcc14. no warnings, no errors.

please do not commit this change.
