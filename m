From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313.pkgs.installer: Fix build
Date: Sat, 10 Feb 2024 15:00:12 +0000
Message-ID: <287761.rc1485157010@nixpkgs.nixlore.dev>
In-Reply-To: <287761.patch.ac83abceb50a@nixpkgs.nixlore.dev>
References: <287761@nixpkgs.nixlore.dev> <287761.patch.ac83abceb50a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287761#discussion_r1485157010
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bootstrap/installer/default.nix b/pkgs/development/python-modules/bootstrap/installer/default.nix
> @@ -7,7 +7,7 @@
>  
>  stdenv.mkDerivation {
>    pname = "${python.libPrefix}-bootstrap-${installer.pname}";
> -  inherit (installer) version src meta;
> +  inherit (installer) version src patches meta;

Can't inherit it like that, because the path will be different.
