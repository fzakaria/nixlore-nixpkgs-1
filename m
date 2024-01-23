From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gdal: add java bindings
Date: Tue, 23 Jan 2024 10:39:00 +0000
Message-ID: <280279.rc1463066942@nixpkgs.nixlore.dev>
In-Reply-To: <280279.patch.e130791ad6e1@nixpkgs.nixlore.dev>
References: <280279@nixpkgs.nixlore.dev> <280279.patch.e130791ad6e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280279#discussion_r1463066942
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gdal/default.nix b/pkgs/development/libraries/gdal/default.nix
> @@ -85,16 +88,20 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +      cmake
> +      doxygen
> +      graphviz
> +      pkg-config
> +      python3.pkgs.setuptools
> +      python3.pkgs.wrapPython
> +      swig
> +    ] ++ javaDeps;

I suggest avoiding not necessary `let` binding here.

```suggestion
  nativeBuildInputs = [
      bison
      cmake
      doxygen
      graphviz
      pkg-config
      python3.pkgs.setuptools
      python3.pkgs.wrapPython
      swig
    ] ++ lib.optionals useJava [ and jdk ];
```
