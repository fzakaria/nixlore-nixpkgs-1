From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] inkscape: 1.3.2 -> 1.4
Date: Sat, 02 Nov 2024 12:48:08 +0000
Message-ID: <348253.rc1826563500@nixpkgs.nixlore.dev>
In-Reply-To: <348253.rc1816376220@nixpkgs.nixlore.dev>
References: <348253@nixpkgs.nixlore.dev> <348253.rc1816376220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348253#discussion_r1826563500
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/inkscape/default.nix b/pkgs/applications/graphics/inkscape/default.nix
> @@ -48,32 +47,36 @@
>  let
>    python3Env = python3.withPackages
>      (ps: with ps; [
> -      appdirs
> +      # Dependencies listed in CMakeScripts/ConfigCPack.cmake, line starts with set(CPACK_DEBIAN_INKSCAPE-EXTENSIONS_PACKAGE_DEPENDS

I tried reproducing this by running the command with the [extensions repo](https://gitlab.com/inkscape/extensions) however it only outputs
```
[
  "Pillow",
  "PyGObject",
  "cssselect",
  "lxml",
  "numpy",
  "packaging",
  "pySerial",
  "pyparsing",
  "python",
  "scour",
  "tinycss2"
]
```
The `fd` command only finds one `pyproject.toml` file in the root of the repository. Did I do something incorrectly?
