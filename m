From: "Franz Pletz" <fpletz@fnordicwalking.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] ncmpc: build manpage and enable regex
Date: Mon, 25 Nov 2024 10:55:50 +0000
Message-ID: <358953.patch.dca2251489bc@nixpkgs.nixlore.dev>
In-Reply-To: <358953@nixpkgs.nixlore.dev>
References: <358953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358953/commits/dca2251489bcd82bb3519292feae7bc4bb710c68
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e999a6f576ed0af4cb57302b8f15c4548cf71e93)
---
 pkgs/by-name/nc/ncmpc/package.nix | 20 ++++++++++++--------
 1 file changed, 12 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/nc/ncmpc/package.nix b/pkgs/by-name/nc/ncmpc/package.nix
index bc4cc32de26b..97589e6b3ba1 100644
--- a/pkgs/by-name/nc/ncmpc/package.nix
+++ b/pkgs/by-name/nc/ncmpc/package.nix
@@ -5,18 +5,16 @@
   meson,
   ninja,
   pkg-config,
+  sphinx,
   glib,
   ncurses,
   libmpdclient,
   gettext,
   boost,
   fmt,
-  pcreSupport ? false,
-  pcre ? null,
+  pcre2,
 }:
 
-assert pcreSupport -> pcre != null;
-
 stdenv.mkDerivation rec {
   pname = "ncmpc";
   version = "0.51";
@@ -34,19 +32,25 @@ stdenv.mkDerivation rec {
     libmpdclient
     boost
     fmt
-  ] ++ lib.optional pcreSupport pcre;
+    pcre2
+  ];
 
   nativeBuildInputs = [
     meson
     ninja
     pkg-config
     gettext
+    sphinx
   ];
 
   mesonFlags = [
-    "-Dlirc=disabled"
-    "-Ddocumentation=disabled"
-  ] ++ lib.optional (!pcreSupport) "-Dregex=disabled";
+    (lib.mesonEnable "lirc" false)
+  ];
+
+  outputs = [
+    "out"
+    "doc"
+  ];
 
   meta = with lib; {
     description = "Curses-based interface for MPD (music player daemon)";
