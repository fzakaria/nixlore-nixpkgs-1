From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meson: fix build for pypy
Date: Sat, 20 Jul 2024 23:43:21 +0000
Message-ID: <328711.rc1685552447@nixpkgs.nixlore.dev>
In-Reply-To: <328711.patch.b9ce0acebe54@nixpkgs.nixlore.dev>
References: <328711@nixpkgs.nixlore.dev> <328711.patch.b9ce0acebe54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328711#discussion_r1685552447
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/meson/package.nix b/pkgs/by-name/me/meson/package.nix
> @@ -92,6 +114,8 @@ python3.pkgs.buildPythonApplication rec {
>    nativeCheckInputs = [
>      ninja
>      pkg-config
> +  ] ++ lib.optionals python3.isPyPy [

This instance of python3 should be changed by pythonPackages too.
