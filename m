From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsStatic.python312: fix build
Date: Tue, 20 Aug 2024 06:48:18 +0000
Message-ID: <335986.rc1722775992@nixpkgs.nixlore.dev>
In-Reply-To: <335986.patch.f4917d289376@nixpkgs.nixlore.dev>
References: <335986@nixpkgs.nixlore.dev> <335986.patch.f4917d289376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335986#discussion_r1722775992
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/cpython/default.nix b/pkgs/development/interpreters/python/cpython/default.nix
> @@ -455,6 +455,10 @@ in with passthru; stdenv.mkDerivation (finalAttrs: {
>      "ac_cv_func_lchmod=no"
>    ] ++ optionals static [
>      "LDFLAGS=-static"
> +    "MODULE_BUILDTYPE=static"
> +  ] ++ optionals (stdenv.hostPlatform.isStatic && stdenv.hostPlatform.isMusl) [
> +    # dlopen is a no-op in static musl builds, and since we build everything without -fPIC its better not to pretend.

```suggestion
    # dlopen is a no-op in static musl builds, and since we build everything without -fPIC it's better not to pretend.
```
