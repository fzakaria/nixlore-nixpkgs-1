From: "KSJ2000" <KSJ2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pygame-sdl2: 2.1.0 -> 8.3.1.24090601; modernize derivation
Date: Mon, 20 Jan 2025 14:55:31 +0000
Message-ID: <374642.rc1922525935@nixpkgs.nixlore.dev>
In-Reply-To: <374642.rc1921613627@nixpkgs.nixlore.dev>
References: <374642@nixpkgs.nixlore.dev> <374642.rc1921613627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374642#discussion_r1922525935
X-GitHub-Login: KSJ2000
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

Hmmm, that makes more sense.
What about `python3.pkgs.buildPythonApplication`? Should that also be just `buildPythonApplication`?
