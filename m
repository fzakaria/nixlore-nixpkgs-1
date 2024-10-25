From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3: proper syntax for Windows patches
Date: Fri, 25 Oct 2024 07:00:38 +0000
Message-ID: <351010.rc1816111206@nixpkgs.nixlore.dev>
In-Reply-To: <351010.rc1815731289@nixpkgs.nixlore.dev>
References: <351010@nixpkgs.nixlore.dev> <351010.rc1815731289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351010#discussion_r1816111206
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/cpython/default.nix b/pkgs/development/interpreters/python/cpython/default.nix
> @@ -310,12 +310,25 @@ in with passthru; stdenv.mkDerivation (finalAttrs: {
> [...]
> +  in (
> +    lib.filter
> +      (
> +        f:
> +          (lib.hasSuffix ".patch" f) &&
> +          (!(lib.any (s: lib.hasSuffix s f) skipped-patches))
> +      )
> +      (lib.filesystem.listFilesRecursive mingw-patch)

No, it's different, because it's examining the contents of an output at eval time, which is IFD:
```
% nix-instantiate -A pkgsCross.mingwW64.python3 https://github.com/NixOS/nixpkgs/tarball/pull/351010/head --no-allow-import-from-derivation
unpacking 'https://github.com/NixOS/nixpkgs/tarball/pull/351010/head' into the Git cache...
error:
       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:34:12:
           33|
           34|   strict = derivationStrict drvAttrs;
             |            ^
           35|

       … while evaluating derivation 'python3-x86_64-w64-mingw32-3.12.6'
         whose name attribute is located at /nix/store/3rrsajixf7mw09ccjczdxj2cbs04i7px-source/pkgs/stdenv/generic/make-derivation.nix:336:7

       … while evaluating attribute 'patches' of derivation 'python3-x86_64-w64-mingw32-3.12.6'
         at /nix/store/3rrsajixf7mw09ccjczdxj2cbs04i7px-source/pkgs/stdenv/generic/make-derivation.nix:400:15:
          399|
          400|       inherit patches;
             |               ^
          401|

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: cannot build '/nix/store/2g908pd3xl5i4f35d869ijkfb5hxvnn2-mingw-python-patches.drv^out' during evaluation because the option 'allow-import-from-derivation' is disabled
```
This filtering needs to happen during the build, not during eval.

(I was wrong about OfBorg though, because it's not testing Windows of course!)
