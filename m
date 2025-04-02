From: "George Huebner" <george@feyor.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nethack: fix build in darwin sandbox
Date: Wed, 02 Apr 2025 20:22:48 +0000
Message-ID: <395586.patch.6bd33a77040c@nixpkgs.nixlore.dev>
In-Reply-To: <395586@nixpkgs.nixlore.dev>
References: <395586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395586/commits/6bd33a77040c7dee5c72b09ef1d853ddd1ddd194
X-GitHub-Login: Feyorsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/nethack/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/games/nethack/default.nix b/pkgs/games/nethack/default.nix
index 3b26417034a7..cd13c26accf3 100644
--- a/pkgs/games/nethack/default.nix
+++ b/pkgs/games/nethack/default.nix
@@ -120,6 +120,7 @@ stdenv.mkDerivation rec {
       -e 's,^HACKDIR=.*$,HACKDIR=\$(PREFIX)/games/lib/\$(GAME)dir,' \
       -e 's,^SHELLDIR=.*$,SHELLDIR=\$(PREFIX)/games,' \
       -e 's,^CFLAGS=-g,CFLAGS=,' \
+      -e 's,/usr/bin/true,${coreutils}/bin/true,g' \
       -i sys/unix/hints/macosx10.14
     sed -e '/define CHDIR/d' -i include/config.h
     ${lib.optionalString qtMode ''
