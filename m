From: "Winter" <winter@winter.cafe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnumeric: unmark as broken on darwin
Date: Tue, 19 Nov 2024 20:56:49 +0000
Message-ID: <357385.patch.42a05916a510@nixpkgs.nixlore.dev>
In-Reply-To: <357385@nixpkgs.nixlore.dev>
References: <357385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357385/commits/42a05916a510afc3c26e31f017cd85c03f95a0d1
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It works now! 🎉

(cherry picked from commit 869c8565c61801da28c6db6e7467f839a13514a3)
---
 pkgs/by-name/gn/gnumeric/package.nix   | 1 -
 pkgs/tools/misc/diffoscope/default.nix | 3 +--
 2 files changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/by-name/gn/gnumeric/package.nix b/pkgs/by-name/gn/gnumeric/package.nix
index 74c9e571375f..04588486de4e 100644
--- a/pkgs/by-name/gn/gnumeric/package.nix
+++ b/pkgs/by-name/gn/gnumeric/package.nix
@@ -38,7 +38,6 @@ in stdenv.mkDerivation rec {
     license = lib.licenses.gpl2Plus;
     homepage = "http://projects.gnome.org/gnumeric/";
     platforms = platforms.unix;
-    broken = with stdenv; isDarwin && isAarch64;
     maintainers = [ maintainers.vcunat ];
   };
 }
diff --git a/pkgs/tools/misc/diffoscope/default.nix b/pkgs/tools/misc/diffoscope/default.nix
index 31f8c6b2c8e4..2aa5aa8ca4a8 100644
--- a/pkgs/tools/misc/diffoscope/default.nix
+++ b/pkgs/tools/misc/diffoscope/default.nix
@@ -215,6 +215,7 @@ python.pkgs.buildPythonApplication rec {
         ghc
         ghostscriptX
         giflib
+        gnumeric
         gnupg
         hdf5
         imagemagick
@@ -246,8 +247,6 @@ python.pkgs.buildPythonApplication rec {
       ])
       # oggvideotools is broken on Darwin, please put it back when it will be fixed?
       ++ lib.optionals stdenv.hostPlatform.isLinux [ oggvideotools ]
-      # This doesn't work on aarch64-darwin
-      ++ lib.optionals (stdenv.hostPlatform.system != "aarch64-darwin") [ gnumeric ]
     )
   );
 
