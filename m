From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meson: fix build for pypy
Date: Sun, 21 Jul 2024 13:12:14 +0000
Message-ID: <328711.rc1685736763@nixpkgs.nixlore.dev>
In-Reply-To: <328711.rc1685552447@nixpkgs.nixlore.dev>
References: <328711@nixpkgs.nixlore.dev> <328711.rc1685552447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328711#discussion_r1685736763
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

Yes, that's what I meant.
