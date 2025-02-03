From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] renpy: 8.3.1.24090601 -> 8.3.4.24120703; modernize derivation
Date: Mon, 03 Feb 2025 11:40:12 +0000
Message-ID: <378312.rc1939237788@nixpkgs.nixlore.dev>
In-Reply-To: <378312.patch.e100269019ac@nixpkgs.nixlore.dev>
References: <378312@nixpkgs.nixlore.dev> <378312.patch.e100269019ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378312#discussion_r1939237788
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/renpy/package.nix b/pkgs/by-name/re/renpy/package.nix
> @@ -97,21 +92,21 @@ stdenv.mkDerivation {
> [...]
>      nightly = False
>      # Look at https://renpy.org/latest.html for what to put.
>      version_name = '64bit Sensation'
>      EOF
>    '';
> 
> -  buildPhase = with python311.pkgs; ''
> +  buildPhase = with python.pkgs; ''

If you are changing this line anyway — does this `with` still do anything currently (`python.pkgs.python` seems to be the same as `python` here)?
