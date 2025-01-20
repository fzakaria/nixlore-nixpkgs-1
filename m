From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pygame-sdl2: 2.1.0 -> 8.3.1.24090601; modernize derivation
Date: Mon, 20 Jan 2025 14:39:37 +0000
Message-ID: <374642.rc1922503502@nixpkgs.nixlore.dev>
In-Reply-To: <374642.rc1921613627@nixpkgs.nixlore.dev>
References: <374642@nixpkgs.nixlore.dev> <374642.rc1921613627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374642#discussion_r1922503502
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

There are multiple Pythons «3» and most Python packages actually support multiple versions, which is why the package should not touch the default `python3` but should take things from the arguments.
