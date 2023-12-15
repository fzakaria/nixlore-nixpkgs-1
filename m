From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teeworlds: apply patch for CVE-2021-43518
Date: Fri, 15 Dec 2023 11:09:48 +0000
Message-ID: <274336.rc1427852911@nixpkgs.nixlore.dev>
In-Reply-To: <274336.rc1427826147@nixpkgs.nixlore.dev>
References: <274336@nixpkgs.nixlore.dev> <274336.rc1427826147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274336#discussion_r1427852911
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/teeworlds/default.nix b/pkgs/games/teeworlds/default.nix
> @@ -1,4 +1,4 @@
> -{ fetchFromGitHub, lib, stdenv, cmake, pkg-config, python3, alsa-lib
> +{ fetchFromGitHub, fetchpatch, lib, stdenv, cmake, pkg-config, python3, alsa-lib

I'm not against it but the vast majority of recent changes in nixpkgs still use `fetchpatch`, we do not need any of the features that comes with `fetchpatch2` (and it appears the initial motivation to introduce it were not resolved https://github.com/NixOS/nixpkgs/issues/32084) so I'm not really sure if it is really worth it at this point.
