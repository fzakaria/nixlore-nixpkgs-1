From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] softhsm: fix and enable strictDeps
Date: Fri, 06 Jun 2025 06:45:42 +0000
Message-ID: <413602.rc2131610299@nixpkgs.nixlore.dev>
In-Reply-To: <413602.rc2131488092@nixpkgs.nixlore.dev>
References: <413602@nixpkgs.nixlore.dev> <413602.rc2131488092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413602#discussion_r2131610299
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/softhsm/package.nix b/pkgs/by-name/so/softhsm/package.nix
> @@ -24,11 +24,17 @@ stdenv.mkDerivation rec {
>      "--localstatedir=$out/var"
>    ];
>  
> +  nativeBuildInputs = [
> +    sqlite

I'm not sure why they check for sqlite3, from a quick look it seems unused. (e.g. `SQLITE3_COMMAND` in CompilerOptions.cmake is only used to check if it exists)

```
checking for sqlite3... /nix/store/x9m20cz8vvv22jjk8ymxgvl9vh72gp0b-sqlite-3.48.0-bin/bin/sqlite3
checking what are the SQLite3 includes...
checking what are the SQLite3 libs...  -lsqlite3
checking sqlite3.h usability... yes
checking sqlite3.h presence... yes
checking for sqlite3.h... yes
checking for sqlite3_prepare_v2 in -lsqlite3... yes
```
