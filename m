From: "pjungkamp" <pjungkamp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] man-db: Add `--with-col` to `configureFlags`
Date: Fri, 01 Nov 2024 15:03:36 +0000
Message-ID: <351862.rc1825927391@nixpkgs.nixlore.dev>
In-Reply-To: <351862.rc1825579458@nixpkgs.nixlore.dev>
References: <351862@nixpkgs.nixlore.dev> <351862.rc1825579458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351862#discussion_r1825927391
X-GitHub-Login: pjungkamp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/man-db/default.nix b/pkgs/tools/misc/man-db/default.nix
> @@ -58,6 +59,7 @@ stdenv.mkDerivation rec {
>      "--with-systemdtmpfilesdir=${placeholder "out"}/lib/tmpfiles.d"
>      "--with-systemdsystemunitdir=${placeholder "out"}/lib/systemd/system"
>      "--with-pager=less"
> +    "--with-col=${util-linuxMinimal}/bin/col"

The fixup commit now:
- uses `--with-col=col`
- adds `util-linuxMinimal` to the `nativeCheckInputs` to make the tests pass
- adds `util-linuxMinimal` to the `makeWrapper` `--prefix PATH` to avoid man errors when there is no `col` in `PATH`

Not having `util-linuxMinimal` in `makeWrapper` makes e.g. `env PATH=/bin man man | cat` fail. This is a real error that might happen if you use `man <something> | <some process>` in a Nix build sandbox, since `col` is not part of `stdenv`.

I honestly don't think that this fixup commit makes sense. Specifying `--with-col=...` in the `configurePhase` essentially makes `col` a hard dependency, that's required for many non-interactive `man` invocations (anything that pipes man stdout output to another process). And if `col` is a hard dependency, we might as well use the absolute path to `col` in the `--with-col=` option instead of adding it to `PATH` through `makeWrapper`....
