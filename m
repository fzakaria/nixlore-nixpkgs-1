From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unixODBCDrivers.psql: replace with pkgs.psqlodbc, fix qtbase build
Date: Tue, 06 Aug 2024 11:50:47 +0000
Message-ID: <332329.rc1705400293@nixpkgs.nixlore.dev>
In-Reply-To: <332329.patch.ae0d5d9cc8dd@nixpkgs.nixlore.dev>
References: <332329@nixpkgs.nixlore.dev> <332329.patch.ae0d5d9cc8dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332329#discussion_r1705400293
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/psqlodbc/default.nix b/pkgs/development/libraries/psqlodbc/default.nix
> @@ -1,4 +1,9 @@
> -{ lib, stdenv, fetchurl, libiodbc, postgresql, openssl }:
> +{ lib, stdenv, fetchurl, postgresql, openssl
> +, withLibiodbc ? false, libiodbc
> +, withUnixODBC ? true, unixODBC
> +}:
> +
> +assert lib.xor withLibiodbc withUnixODBC;

TIL
