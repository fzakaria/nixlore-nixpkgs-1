From: "Adam Jedrzejewski" <adamjedrzejewski@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nethack: enable curses on darwin
Date: Tue, 20 Feb 2024 13:51:12 +0000
Message-ID: <290200.patch.eaffd2500fb3@nixpkgs.nixlore.dev>
In-Reply-To: <290200@nixpkgs.nixlore.dev>
References: <290200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290200/commits/eaffd2500fb3ab7b073f3b3bf9e80deb9044b7a7
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/nethack/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/games/nethack/default.nix b/pkgs/games/nethack/default.nix
index fbbdfeabe31b..524d58e0d6d8 100644
--- a/pkgs/games/nethack/default.nix
+++ b/pkgs/games/nethack/default.nix
@@ -61,6 +61,7 @@ in stdenv.mkDerivation rec {
       -e 's,^WINTTYLIB=.*,WINTTYLIB=-lncurses,' \
       -i sys/unix/hints/linux
     sed \
+      -e 's,^#WANT_WIN_CURSES=1$,WANT_WIN_CURSES=1,' \
       -e 's,^CC=.*$,CC=${stdenv.cc.targetPrefix}cc,' \
       -e 's,^HACKDIR=.*$,HACKDIR=\$(PREFIX)/games/lib/\$(GAME)dir,' \
       -e 's,^SHELLDIR=.*$,SHELLDIR=\$(PREFIX)/games,' \
