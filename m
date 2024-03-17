From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/72] Minimal set of changes to get FreeBSD stdenv building again
Date: Sun, 17 Mar 2024 10:03:02 +0000
Message-ID: <296581.rc1527462553@nixpkgs.nixlore.dev>
In-Reply-To: <296581.patch.1fccf6a0e07d@nixpkgs.nixlore.dev>
References: <296581@nixpkgs.nixlore.dev> <296581.patch.1fccf6a0e07d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296581#discussion_r1527462553
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/bsd/freebsd/by-name/filterSource.nix b/pkgs/os-specific/bsd/freebsd/by-name/filterSource.nix
> @@ -0,0 +1,11 @@
> +{ lib, pkgsBuildBuild, runCommand, writeText, source }:
> +{ pname, path, extraPaths ? [] }:
> +let
> +  sortedPaths = lib.naturalSort ([ path ] ++ extraPaths);

Does rsync wants these paths to be sorted? Or is this to avoid rebuilds?
