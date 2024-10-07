From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] akkuPackages.*: add an 'akku-' prefix to the package names
Date: Mon, 07 Oct 2024 14:05:35 +0000
Message-ID: <346987.rc1790294983@nixpkgs.nixlore.dev>
In-Reply-To: <346987.patch.a6614061b679@nixpkgs.nixlore.dev>
References: <346987@nixpkgs.nixlore.dev> <346987.patch.a6614061b679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346987#discussion_r1790294983
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/akku/default.nix b/pkgs/tools/package-management/akku/default.nix
> @@ -1,7 +1,7 @@
> -{ lib, newScope, stdenv, fetchurl }:
> +{ lib, newScope, fetchurl }:
>  lib.makeScope newScope (self: rec {
>  
> -  fetchAkku = { name, url, sha256, ... }:
> +  fetchAkku = { url, sha256, ... }:

While we are at it, since `fetchAkku` is nothing special, should we just use `fetchurl` in its place?
