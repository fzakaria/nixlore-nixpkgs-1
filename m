From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tests.stdenv.structuredAttrsByDefault.test-cc-wrapper-substitutions: fix on darwin
Date: Fri, 16 May 2025 03:13:49 +0000
Message-ID: <406062.rc2092249024@nixpkgs.nixlore.dev>
In-Reply-To: <406062.rc2090696771@nixpkgs.nixlore.dev>
References: <406062@nixpkgs.nixlore.dev> <406062.rc2090696771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406062#discussion_r2092249024
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/lua-5/5.4.darwin.patch b/pkgs/development/interpreters/lua-5/5.4.darwin.patch
> @@ -5,15 +5,15 @@
>   TO_BIN= lua luac
>   TO_INC= lua.h luaconf.h lualib.h lauxlib.h lua.hpp
>  -TO_LIB= liblua.a
> -+TO_LIB= liblua.${version}.dylib
> ++TO_LIB= liblua.${pkgversion}.dylib

It's because we can't get an environment variable named `version` into a derivation with `__structuredAttrs` set:

```
error: The `env` attribute set cannot contain any attributes passed to derivation. The following attributes are overlapping:
  - version: in `env`: "meow"; in derivation arguments: "2.12.1"
```

So we set an environment variable named `pkgversion` to the value of `version`, then switch the patch from using `${version}`, as `$version` won't be set anymore.

So it's not a functional change, just a name change to keep the current behavior.
