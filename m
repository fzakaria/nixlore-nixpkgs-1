From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rustPlatform.importCargoLock: allow duplicated packages with git.
Date: Mon, 27 Jan 2025 17:39:01 +0000
Message-ID: <282798.rc1930945920@nixpkgs.nixlore.dev>
In-Reply-To: <282798.patch.356c02d3c706@nixpkgs.nixlore.dev>
References: <282798@nixpkgs.nixlore.dev> <282798.patch.356c02d3c706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282798#discussion_r1930945920
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/test/import-cargo-lock/git-dependency-rev-with-hash/default.nix b/pkgs/build-support/rust/test/import-cargo-lock/git-dependency-rev-with-hash/default.nix
> @@ -0,0 +1,31 @@
> +{ lib, rustPlatform }:
> +let
> +  fs = lib.fileset;

I think `fileset` has been temporarily forbidden from being used in nixpkgs, so you probably have to use something else. (e.g. putting all required files and directories into a new base directory, and using that as the `src` for the derivation
