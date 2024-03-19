From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/67] Avoid top-level `with ...;` in pkgs/development/lisp-modules-obsolete/openssl-lib-marked.nix
Date: Tue, 19 Mar 2024 23:07:36 +0000
Message-ID: <297289.patch.06cb841ba8e0@nixpkgs.nixlore.dev>
In-Reply-To: <297289@nixpkgs.nixlore.dev>
References: <297289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297289/commits/06cb841ba8e03bd1010cee354d2cb3cb8fdbc2cc
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../lisp-modules-obsolete/openssl-lib-marked.nix  | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/lisp-modules-obsolete/openssl-lib-marked.nix b/pkgs/development/lisp-modules-obsolete/openssl-lib-marked.nix
index 186ef14b4068..e190aaa36688 100644
--- a/pkgs/development/lisp-modules-obsolete/openssl-lib-marked.nix
+++ b/pkgs/development/lisp-modules-obsolete/openssl-lib-marked.nix
@@ -1,12 +1,19 @@
-with import ../../../default.nix {};
+
+let
+  pkgs = import ../../../default.nix {};
+
+  inherit (pkgs) openssl runCommand;
+  inherit (pkgs.lib) getLib getVersion;
+in
+
 runCommand "openssl-lib-marked" {} ''
   mkdir -p "$out/lib"
   for lib in ssl crypto; do
-    version="${lib.getVersion openssl}"
-    ln -s "${lib.getLib openssl}/lib/lib$lib.so" "$out/lib/lib$lib.so.$version"
+    version="${getVersion openssl}"
+    ln -s "${getLib openssl}/lib/lib$lib.so" "$out/lib/lib$lib.so.$version"
     version="$(echo "$version" | sed -re 's/[a-z]+$//')"
     while test -n "$version"; do
-      ln -sfT "${lib.getLib openssl}/lib/lib$lib.so" "$out/lib/lib$lib.so.$version"
+      ln -sfT "${getLib openssl}/lib/lib$lib.so" "$out/lib/lib$lib.so.$version"
       nextversion="''${version%.*}"
       if test "$version" = "$nextversion"; then
         version=
