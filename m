From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gettext: make `archive.dir.tar` reproducible
Date: Sat, 01 Mar 2025 20:04:43 +0000
Message-ID: <384987.rc1976483426@nixpkgs.nixlore.dev>
In-Reply-To: <384987.patch.06416f1cf0d4@nixpkgs.nixlore.dev>
References: <384987@nixpkgs.nixlore.dev> <384987.patch.06416f1cf0d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384987#discussion_r1976483426
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gettext/default.nix b/pkgs/development/libraries/gettext/default.nix
> @@ -63,7 +63,7 @@ stdenv.mkDerivation rec {
>          mkdir -p "$oldFilesDir/$(dirname "$oldFile")"
>          cp gettext-tools/gnulib-m4/extern-inline.m4 "$oldFilesDir/$oldFile"
>        done
> -      tar uf gettext-tools/misc/archive.dir.tar -C "$oldFilesDir" "''${oldFiles[@]}"
> +      tar uf gettext-tools/misc/archive.dir.tar --sort=name --mtime="@$${SOURCE_DATE_EPOCH}" --owner=0 --group=0 --numeric-owner -C "$oldFilesDir" "''${oldFiles[@]}"

This comes out as `-mtime=@1{SOURCE_DATE_EPOCH}'` and tar complains about it:
```
tar: Substituting -9223372036854775807 for unknown date format '@1{SOURCE_DATE_EPOCH}'
```
```suggestion
      tar uf gettext-tools/misc/archive.dir.tar --sort=name --mtime="@$SOURCE_DATE_EPOCH" --owner=0 --group=0 --numeric-owner -C "$oldFilesDir" "''${oldFiles[@]}"
```
