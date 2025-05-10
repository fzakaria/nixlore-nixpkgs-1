From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sqlite: 3.48.0 -> 3.50.1
Date: Sat, 10 May 2025 19:54:17 +0000
Message-ID: <398702.rc2083278662@nixpkgs.nixlore.dev>
In-Reply-To: <398702.patch.4affcf85e0f6@nixpkgs.nixlore.dev>
References: <398702@nixpkgs.nixlore.dev> <398702.patch.4affcf85e0f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398702#discussion_r2083278662
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/sqlite/default.nix b/pkgs/development/libraries/sqlite/default.nix
> @@ -77,9 +68,21 @@ stdenv.mkDerivation rec {
> [...]
> +  # on a per-output basis.
> +  setOutputFlags = false;
> +
> +  configureFlags =
> +    [
> +      "--bindir=$(bin)/bin"
> +      "--includedir=$(dev)/include"
> +      "--libdir=$(out)/lib"

You need to use `${placeholder "dev"}` when using `nix` context. Otherwise non-Makefile contexts do not expand `$(dev)` variable:

```
$ cat /nix/store/...-sqlite-3.49.2-dev/lib/pkgconfig/sqlite3.pc
...
includedir=$(dev)/include
...
```

This breaks packages like `rpm` as:

```
CMake Error in lib/CMakeLists.txt:
  Imported target "PkgConfig::SQLITE" includes non-existent path

    "$(dev)/include"

  in its INTERFACE_INCLUDE_DIRECTORIES.  Possible reasons include:
```
