From: "Philipp Jungkamp" <p.jungkamp@gmx.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] man-db: Add `--with-col` to `configureFlags`
Date: Mon, 28 Oct 2024 11:06:06 +0000
Message-ID: <351862.patch.e982db441062@nixpkgs.nixlore.dev>
In-Reply-To: <351862@nixpkgs.nixlore.dev>
References: <351862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351862/commits/e982db441062bc0d6a91eeba6d20c92f7faf4a8b
X-GitHub-Login: pjungkamp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Piping the output of man to a file (not a tty) is supposed to strip
the formatting (ANSI escape sequences) from the output text if the
MAN_KEEP_FORMATTING environment variable is undefined.

Stripping of ansi escape sequences is done using `col` from `util-linux`. the
build system uses the value of the `--with-col` flag or tries to find `col`
in `path` during the build.  if no `col` is found or specified the documented
stripping of ansi sequences won't be performed.

Add the `--with-col` flag to fix piping of man pages as plain text.

Use `util-linuxMinimal` to avoid a cyclic dependency.
---
 pkgs/by-name/ma/man-db/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ma/man-db/package.nix b/pkgs/by-name/ma/man-db/package.nix
index 9bafa723dcf8..6b1a52dba42a 100644
--- a/pkgs/by-name/ma/man-db/package.nix
+++ b/pkgs/by-name/ma/man-db/package.nix
@@ -11,6 +11,7 @@
 , nixosTests
 , pkg-config
 , stdenv
+, util-linuxMinimal
 , zstd
 }:
 
@@ -58,6 +59,7 @@ stdenv.mkDerivation rec {
     "--with-systemdtmpfilesdir=${placeholder "out"}/lib/tmpfiles.d"
     "--with-systemdsystemunitdir=${placeholder "out"}/lib/systemd/system"
     "--with-pager=less"
+    "--with-col=${util-linuxMinimal}/bin/col"
   ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
     "ac_cv_func__set_invalid_parameter_handler=no"
     "ac_cv_func_posix_fadvise=no"
