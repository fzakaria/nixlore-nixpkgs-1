From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xemu: refactor
Date: Sun, 24 Mar 2024 23:12:08 +0000
Message-ID: <294762.rc1536933126@nixpkgs.nixlore.dev>
In-Reply-To: <294762.rc1527633321@nixpkgs.nixlore.dev>
References: <294762@nixpkgs.nixlore.dev> <294762.rc1527633321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294762#discussion_r1536933126
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xe/xemu/package.nix b/pkgs/by-name/xe/xemu/package.nix
> @@ -91,13 +92,18 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>        --replace 'date -u' "date -d @$SOURCE_DATE_EPOCH '+%Y-%m-%d %H:%M:%S'"
> -    # When the data below can't be obtained through git, the build process tries
> -    # to run `XEMU_COMMIT=$(cat XEMU_COMMIT)` (and similar)
> +  '';
> +
> +  preConfigure = ''
> +    configureFlagsArray+=("--extra-cflags=-DXBOX=1 -Wno-error=redundant-decls")
> +  '' + "\n" +

Something about keeping the blank lines... I will remove.
