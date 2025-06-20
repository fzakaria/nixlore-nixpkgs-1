From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313Packages.flask-security: fix python 3.13 compat
Date: Fri, 20 Jun 2025 15:44:14 +0000
Message-ID: <418456.rc2159279534@nixpkgs.nixlore.dev>
In-Reply-To: <418456.rc2159262341@nixpkgs.nixlore.dev>
References: <418456@nixpkgs.nixlore.dev> <418456.rc2159262341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418456#discussion_r2159279534
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flask-sqlalchemy-lite/default.nix b/pkgs/development/python-modules/flask-sqlalchemy-lite/default.nix
> @@ -21,6 +22,14 @@ buildPythonPackage rec {
>      hash = "sha256-LpdPp5Gp74DSJqD1DJqwNeaMKdN5pEAUkxnKGYZcVis=";
>    };
>  
> +  patches = [
> +    # fix python3.13 compat
> +    (fetchpatch2 {

> What's the reason for using fetchpatch2? I think it should be avoided if fetchpatch works fine.

This:

> In the interest of keeping our maintenance burden and the size of Nixpkgs to a minimum, patches already merged upstream or published elsewhere should be retrieved using fetchpatch2

https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#fetching-patches
