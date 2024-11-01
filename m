From: "pjungkamp" <pjungkamp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] man-db: Add `--with-col` to `configureFlags`
Date: Fri, 01 Nov 2024 09:25:16 +0000
Message-ID: <351862.rc1825625072@nixpkgs.nixlore.dev>
In-Reply-To: <351862.rc1825579458@nixpkgs.nixlore.dev>
References: <351862@nixpkgs.nixlore.dev> <351862.rc1825579458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351862#discussion_r1825625072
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

The code uses a `PROG_COL` preprocessor define to check for the presence of `col` that will either be set to an absolute path from the PATH of the build environment or to the value of `--with-col`, meaning we pretty much **must** set the `--with-col` flag to something.

I reckon it might work if we use `--with-col=col` and then add it to the PATH in makeWrapper. But haven't tried that yet.

Check out the linked issue for more details and links to the source code.
