From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pygame-sdl2: 2.1.0 -> 8.3.1.24090601; modernize derivation
Date: Mon, 20 Jan 2025 15:37:48 +0000
Message-ID: <374642.rc1922581425@nixpkgs.nixlore.dev>
In-Reply-To: <374642.rc1921613627@nixpkgs.nixlore.dev>
References: <374642@nixpkgs.nixlore.dev> <374642.rc1921613627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374642#discussion_r1922581425
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pygame-sdl2/default.nix b/pkgs/development/python-modules/pygame-sdl2/default.nix
> @@ -1,68 +1,61 @@
> [...]
> -  version = "2.1.0";
> -  renpy_version = renpy.base_version;
> -in
>  
> -buildPythonPackage {
> -  inherit pname version;
> -  name = "${pname}-${version}-${renpy_version}";
> +python3.pkgs.buildPythonPackage rec {

Almost all of those are outside `pythonPackages` and use a specific Python version because they are expected to be used independently, not as a part of a set of libraries where something else drives the choice of an exact Python version. So there it is considered fine to only provide one version.
