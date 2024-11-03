From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] _7zz: disable UASM properly
Date: Sun, 03 Nov 2024 10:18:32 +0000
Message-ID: <353272.c2453372731@nixpkgs.nixlore.dev>
In-Reply-To: <353272@nixpkgs.nixlore.dev>
References: <353272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353272#issuecomment-2453372731
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't really judge what is happening here in `7zz`, but I tried to build some of the currently failing `kdePackages` and played with `kdePackages.ksudoku` for a while (after cherry-picking the commit onto current [`nixos-unstable`](https://github.com/NixOS/nixpkgs/tree/7ffd9ae656aec493492b44d0ddfb28e79a1ea25d)), so it seems to be alright!

Note that `nixpkgs-review` failed, i.e. it did *not* report failing packages, but failed to build a report at all.  I hope that's not indicative of a deeper problem.

  error message of `nixpkgs-review`
```
error: builder for '/nix/store/rpmw4xzahqsp797h2byr5clw2wkn7c90-env.drv' failed with exit code 2;
       last 10 log lines:
       > warning: collision between `/nix/store/1n66vwy776y0lhqa1jr7yad0rhphixwi-pixelfed-0.12.3/vendor/bin/var-dump-server' and `/nix/store/ydh5p9xpspjyzg03vlw0jg08dfzhd7ym-bookstack/vendor/bin/var-dump-server'
       > warning: collision between `/nix/store/1n66vwy776y0lhqa1jr7yad0rhphixwi-pixelfed-0.12.3/vendor/bin/patch-type-declarations' and `/nix/store/ydh5p9xpspjyzg03vlw0jg08dfzhd7ym-bookstack/vendor/bin/patch-type-declarations'
       > warning: collision between `/nix/store/1n66vwy776y0lhqa1jr7yad0rhphixwi-pixelfed-0.12.3/vendor/bin/carbon' and `/nix/store/ydh5p9xpspjyzg03vlw0jg08dfzhd7ym-bookstack/vendor/bin/carbon'
       > warning: collision between `/nix/store/1n66vwy776y0lhqa1jr7yad0rhphixwi-pixelfed-0.12.3/vendor/bin/doctrine-dbal' and `/nix/store/ydh5p9xpspjyzg03vlw0jg08dfzhd7ym-bookstack/vendor/bin/doctrine-dbal'
       > warning: collision between `/nix/store/1n66vwy776y0lhqa1jr7yad0rhphixwi-pixelfed-0.12.3/vendor/bin/php-parse' and `/nix/store/ydh5p9xpspjyzg03vlw0jg08dfzhd7ym-bookstack/vendor/bin/php-parse'
       > warning: collision between `/nix/store/1n66vwy776y0lhqa1jr7yad0rhphixwi-pixelfed-0.12.3/vendor/bin/psysh' and `/nix/store/ydh5p9xpspjyzg03vlw0jg08dfzhd7ym-bookstack/vendor/bin/psysh'
       > warning: collision between `/nix/store/1n66vwy776y0lhqa1jr7yad0rhphixwi-pixelfed-0.12.3/vendor/autoload.php' and `/nix/store/ydh5p9xpspjyzg03vlw0jg08dfzhd7ym-bookstack/vendor/autoload.php'
       > warning: collision between dangling symlink `/nix/store/1n66vwy776y0lhqa1jr7yad0rhphixwi-pixelfed-0.12.3/.env' and dangling symlink `/nix/store/ydh5p9xpspjyzg03vlw0jg08dfzhd7ym-bookstack/.env'
       > warning: collision between dangling symlink `/nix/store/1n66vwy776y0lhqa1jr7yad0rhphixwi-pixelfed-0.12.3/storage' and dangling symlink `/nix/store/ydh5p9xpspjyzg03vlw0jg08dfzhd7ym-bookstack/storage'
       > error: not a directory: `/nix/store/1n66vwy776y0lhqa1jr7yad0rhphixwi-pixelfed-0.12.3/bootstrap'
       For full logs, run 'nix log /nix/store/rpmw4xzahqsp797h2byr5clw2wkn7c90-env.drv'.
error: 1 dependencies of derivation '/nix/store/2sbiaiz3vxwlxl1frszny9ixhadxn6v5-review-shell.drv' failed to build
```
