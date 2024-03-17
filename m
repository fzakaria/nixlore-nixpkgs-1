From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/72] Minimal set of changes to get FreeBSD stdenv building again
Date: Sun, 17 Mar 2024 10:07:47 +0000
Message-ID: <296581.rc1527463372@nixpkgs.nixlore.dev>
In-Reply-To: <296581.rc1527462553@nixpkgs.nixlore.dev>
References: <296581@nixpkgs.nixlore.dev> <296581.rc1527462553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296581#discussion_r1527463372
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/bsd/freebsd/by-name/filterSource.nix b/pkgs/os-specific/bsd/freebsd/by-name/filterSource.nix
> @@ -0,0 +1,11 @@
> +{ lib, pkgsBuildBuild, runCommand, writeText, source }:
> +{ pname, path, extraPaths ? [] }:
> +let
> +  sortedPaths = lib.naturalSort ([ path ] ++ extraPaths);

Genuinely unsure. Another @artemist commit: https://github.com/rhelmot/nixpkgs/commit/b4b9e450a3b74d4437ddbb5e5fe2ec5b0ef24805

Maybe it was to make it possible to binary search some issue which was coming up during filtering?
