From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] resticprofile: fix darwin build by disabling some additional tests
Date: Sun, 28 Jul 2024 22:01:41 +0000
Message-ID: <330502.rc1694344564@nixpkgs.nixlore.dev>
In-Reply-To: <330502.rc1694342781@nixpkgs.nixlore.dev>
References: <330502@nixpkgs.nixlore.dev> <330502.rc1694342781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330502#discussion_r1694344564
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/resticprofile/package.nix b/pkgs/by-name/re/resticprofile/package.nix
> @@ -50,11 +50,8 @@ buildGoModule rec {
> [...]
>      rm restic/downloader_test.go # tries to use network
>      rm schedule/schedule_test.go # tries to use systemctl
> -
> -    # `config/path_test.go` expects `$HOME` to be the same as `~nixbld` which is `$NIX_BUILD_TOP`
> -    export HOME="$NIX_BUILD_TOP"
> -    # `util/tempdir_test.go` expects `$HOME/.cache` to exist
> -    mkdir "$HOME/.cache"
> +    rm config/path_test.go # expects normal environment

Disabling these tests removes unnecessary logic, that, IMO, just clutters the expression and is very hacky.

These tests just mostly just check that the user running them uses a normal file system with regular permissions.

I don't think we lose much by removing these tests.
