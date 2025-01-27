From: "junjihashimoto" <junjihashimoto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rustPlatform.importCargoLock: allow duplicated packages with git.
Date: Mon, 27 Jan 2025 20:30:46 +0000
Message-ID: <282798.rc1931150556@nixpkgs.nixlore.dev>
In-Reply-To: <282798.patch.356c02d3c706@nixpkgs.nixlore.dev>
References: <282798@nixpkgs.nixlore.dev> <282798.patch.356c02d3c706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282798#discussion_r1931150556
X-GitHub-Login: junjihashimoto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/test/import-cargo-lock/git-dependency-rev-non-workspace-nested-crate/default.nix b/pkgs/build-support/rust/test/import-cargo-lock/git-dependency-rev-non-workspace-nested-crate/default.nix
> @@ -29,6 +30,7 @@ rustPlatform.buildRustPackage {
>    buildInputs =
>      [
>        openssl
> +      zlib

It wasn't necessary on Linux, but it seems to be necessary on Darwin.
