From: "artemist" <artemist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/72] Minimal set of changes to get FreeBSD stdenv building again
Date: Sun, 17 Mar 2024 17:06:24 +0000
Message-ID: <296581.rc1527563743@nixpkgs.nixlore.dev>
In-Reply-To: <296581.rc1527462553@nixpkgs.nixlore.dev>
References: <296581@nixpkgs.nixlore.dev> <296581.rc1527462553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296581#discussion_r1527563743
X-GitHub-Login: artemist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/bsd/freebsd/by-name/filterSource.nix b/pkgs/os-specific/bsd/freebsd/by-name/filterSource.nix
> @@ -0,0 +1,11 @@
> +{ lib, pkgsBuildBuild, runCommand, writeText, source }:
> +{ pname, path, extraPaths ? [] }:
> +let
> +  sortedPaths = lib.naturalSort ([ path ] ++ extraPaths);

It's not technically required, but the rsync man page says "NOTE: sorting the list of files in the --files-from input helps rsync to be more efficient, as it will avoid re-visiting the path elements that are shared between adjacent entries."

This isn't generally a problem but we do sometimes have both a child and its parent in the list. It also has the added benefit of reducing rebuilds as you've mentioned.
