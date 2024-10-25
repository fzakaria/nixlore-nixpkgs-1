From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] inkscape: 1.3.2 -> 1.4
Date: Fri, 25 Oct 2024 09:46:45 +0000
Message-ID: <348253.rc1816376220@nixpkgs.nixlore.dev>
In-Reply-To: <348253.patch.5a072ae0ed1f@nixpkgs.nixlore.dev>
References: <348253@nixpkgs.nixlore.dev> <348253.patch.5a072ae0ed1f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348253#discussion_r1816376220
X-GitHub-Login: jtojnar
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

The relevant listing is https://gitlab.com/inkscape/extensions/-/blob/7e13b1b747ef01b240cf8c8581c48a87518370fe/pyproject.toml#L26-39 and in the other pyproject files:

```ShellSession
$ tomlq --slurp 'map(.tool.poetry.dependencies | to_entries | map(.key)) | flatten | unique' $(fd pyproject.toml ~/Projects/inkscape)
[
  "CacheControl",
  "Pillow",
  "PyGObject",
  "appdirs",
  "beautifulsoup4",
  "cssselect",
  "filelock",
  "inkex",
  "lxml",
  "numpy",
  "packaging",
  "pillow",
  "pySerial",
  "pyparsing",
  "python",
  "requests",
  "scour",
  "tinycss2",
  "zstandard"
]
```

The cachecontrol optional dependencies were intentionally next to the cachecontrol.
