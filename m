From: "summersamara" <summersamara@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/13] fix format
Date: Sun, 14 Jul 2024 18:27:51 +0000
Message-ID: <327172.patch.561232db1556@nixpkgs.nixlore.dev>
In-Reply-To: <327172@nixpkgs.nixlore.dev>
References: <327172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327172/commits/561232db155676bf6961358cfff4bf418e8d94cb
X-GitHub-Login: summersamara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/visual-hexdiff/package.nix | 20 +++++++++++---------
 1 file changed, 11 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/vi/visual-hexdiff/package.nix b/pkgs/by-name/vi/visual-hexdiff/package.nix
index b127f0869826..3e374ae7d997 100644
--- a/pkgs/by-name/vi/visual-hexdiff/package.nix
+++ b/pkgs/by-name/vi/visual-hexdiff/package.nix
@@ -26,15 +26,17 @@ stdenv.mkDerivation {
     })
   ];
 
-  postPatch = ''
-    # Fix compiler error that wants a string literal as format string for `wprintw`
-    substituteInPlace sel_file.c \
-      --replace-fail 'wprintw(win, txt_aide_fs[foo]);' 'wprintw(win, "%s", txt_aide_fs[foo]);'
-  '' + lib.optionalString stdenv.hostPlatform.isDarwin ''
-    # Fix compiler error on Darwin: conflicting types for 'strdup'
-    substituteInPlace sel_file.c \
-      --replace-fail 'char *strdup(char *);' ' '
-  '';
+  postPatch =
+    ''
+      # Fix compiler error that wants a string literal as format string for `wprintw`
+      substituteInPlace sel_file.c \
+        --replace-fail 'wprintw(win, txt_aide_fs[foo]);' 'wprintw(win, "%s", txt_aide_fs[foo]);'
+    ''
+    + lib.optionalString stdenv.hostPlatform.isDarwin ''
+      # Fix compiler error on Darwin: conflicting types for 'strdup'
+      substituteInPlace sel_file.c \
+        --replace-fail 'char *strdup(char *);' ' '
+    '';
 
   buildInputs = [ ncurses ];
 
