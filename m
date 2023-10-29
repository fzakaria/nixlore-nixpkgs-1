From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kea: allow kea to cross-compile
Date: Sun, 29 Oct 2023 17:51:29 +0000
Message-ID: <263516.rc1375481969@nixpkgs.nixlore.dev>
In-Reply-To: <263516.rc1375479277@nixpkgs.nixlore.dev>
References: <263516@nixpkgs.nixlore.dev> <263516.rc1375479277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263516#discussion_r1375481969
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/kea/default.nix b/pkgs/tools/networking/kea/default.nix
> @@ -59,7 +63,7 @@ stdenv.mkDerivation rec {
>    nativeBuildInputs = [
>      autoreconfHook
>      pkg-config
> -  ] ++ (with python3.pkgs; [
> +  ] ++ (with buildPackages.python3.pkgs; [

Try `with python3Packages;` instead.
