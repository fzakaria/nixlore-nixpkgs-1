From: "Matt McHenry" <github@matt.mchenryfamily.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] avidemux: fix missing libraries at startup
Date: Sun, 05 Nov 2023 00:28:22 +0000
Message-ID: <265545.patch.fa1e6b8f4570@nixpkgs.nixlore.dev>
In-Reply-To: <265545@nixpkgs.nixlore.dev>
References: <265545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265545/commits/fa1e6b8f457021652df67d7c823f19fe0d11ff9f
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

by adding $out/lib to LD_LIBRARY_PATH, as suggested by @revuwa and
@mgurlitz in #239424

fixes #239424
---
 pkgs/applications/video/avidemux/default.nix | 14 +++++---------
 1 file changed, 5 insertions(+), 9 deletions(-)

diff --git a/pkgs/applications/video/avidemux/default.nix b/pkgs/applications/video/avidemux/default.nix
index 856bc95a477d..a445a9832a11 100644
--- a/pkgs/applications/video/avidemux/default.nix
+++ b/pkgs/applications/video/avidemux/default.nix
@@ -57,7 +57,11 @@ stdenv.mkDerivation rec {
 
   buildCommand = let
     wrapWith = makeWrapper: filename:
-      "${makeWrapper} ${filename} --set ADM_ROOT_DIR $out --prefix LD_LIBRARY_PATH : ${libXext}/lib";
+      ''
+        ${makeWrapper} ${filename} \
+          --set ADM_ROOT_DIR $out \
+          --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ libXext (placeholder "out") ]}
+      '';
     wrapQtApp = wrapWith "wrapQtApp";
     wrapProgram = wrapWith "wrapProgram";
   in ''
@@ -93,13 +97,5 @@ stdenv.mkDerivation rec {
     # "CPU not supported" errors on AArch64
     platforms = [ "i686-linux" "x86_64-linux" ];
     license = licenses.gpl2;
-    # Downstream we experience:
-    #
-    # https://github.com/NixOS/nixpkgs/issues/239424
-    #
-    # Upstream doesn't have a contact page / Bug tracker, so it's not easy to
-    # notify them about it. Using firejail might help, as some commented
-    # downstream.
-    broken = true;
   };
 }
