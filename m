From: "Alex Mason" <github.com@me.axman6.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnat14: add aarch64-darwin support
Date: Wed, 26 Feb 2025 07:35:48 +0000
Message-ID: <385189.patch.2a8bd634071f@nixpkgs.nixlore.dev>
In-Reply-To: <385189@nixpkgs.nixlore.dev>
References: <385189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385189/commits/2a8bd634071fc1399624ea34f551a1b1d40db58e
X-GitHub-Login: axman6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/gnat-bootstrap/default.nix      | 23 +++++++++++++++----
 pkgs/top-level/all-packages.nix               |  2 --
 2 files changed, 18 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/compilers/gnat-bootstrap/default.nix b/pkgs/development/compilers/gnat-bootstrap/default.nix
index 4e54e78ba904..37df2343795c 100644
--- a/pkgs/development/compilers/gnat-bootstrap/default.nix
+++ b/pkgs/development/compilers/gnat-bootstrap/default.nix
@@ -85,6 +85,11 @@ stdenv.mkDerivation (
               hash = "sha256-DC95udGSzRDE22ON4UpekxTYWOSBeUdJvILbSFj6MFQ=";
               upstreamTriplet = "x86_64-pc-linux-gnu";
             };
+            aarch64-darwin = {
+              inherit url;
+              hash = "sha256-Bjl6iuM2xLknezR92j/kpDYpxqTcxK1v8rffmivOAVw=";
+              upstreamTriplet = "aarch64-apple-darwin23.2.0";
+            };
           }
           .${stdenv.hostPlatform.system} or throwUnsupportedSystem;
         "14" =
@@ -108,6 +113,11 @@ stdenv.mkDerivation (
               hash = "sha256-SVW/0yyj6ZH1GAjvD+unII+zSLGd3KGFt1bjjQ3SEFU=";
               upstreamTriplet = "aarch64-linux-gnu";
             };
+            aarch64-darwin = {
+              inherit url;
+              hash = "sha256-/nARwdQzAMd41fslUbrgloxn0hVZp9PokfQ9yPmL1g8=";
+              upstreamTriplet = "aarch64-apple-darwin23.6.0";
+            };
           }
           .${stdenv.hostPlatform.system} or throwUnsupportedSystem;
       };
@@ -214,7 +224,7 @@ stdenv.mkDerivation (
       # [2]: https://gcc.gnu.org/onlinedocs/gcc-12.2.0/gcc/Fixed-Headers.html
 
       + lib.optionalString (stdenv.hostPlatform.isDarwin) ''
-        upstreamBuildPrefix="/Users/runner/work/GNAT-FSF-builds/GNAT-FSF-builds/sbx/x86_64-darwin/gcc/install"
+        upstreamBuildPrefix="/Users/runner/work/GNAT-FSF-builds/GNAT-FSF-builds/sbx/${stdenv.hostPlatform.system}/gcc/install"
         for i in "$out"/lib/*.dylib "$out"/lib/gcc/*/*/adalib/*.dylib; do
           if [[ -f "$i" && ! -h "$i" ]]; then
             install_name_tool -id "$i" "$i" || true
@@ -246,10 +256,13 @@ stdenv.mkDerivation (
       homepage = "https://www.gnu.org/software/gnat";
       license = licenses.gpl3;
       maintainers = with maintainers; [ ethindp ];
-      platforms = [
-        "x86_64-linux"
-        "x86_64-darwin"
-      ] ++ lib.optionals (lib.versionAtLeast majorVersion "14") [ "aarch64-linux" ];
+      platforms =
+        [
+          "x86_64-linux"
+          "x86_64-darwin"
+        ]
+        ++ lib.optionals (lib.versionAtLeast majorVersion "14") [ "aarch64-linux" ]
+        ++ lib.optionals (lib.versionAtLeast majorVersion "13") [ "aarch64-darwin" ];
       sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     };
   }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 398bd086ccfb..3ce0874ed6a2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6252,7 +6252,6 @@ with pkgs;
           stdenv.hostPlatform == stdenv.targetPlatform
           && stdenv.buildPlatform == stdenv.hostPlatform
           && stdenv.buildPlatform.isDarwin
-          && stdenv.buildPlatform.isx86_64
         then
           overrideCC stdenv gnat-bootstrap13
         else
@@ -6280,7 +6279,6 @@ with pkgs;
           stdenv.hostPlatform == stdenv.targetPlatform
           && stdenv.buildPlatform == stdenv.hostPlatform
           && stdenv.buildPlatform.isDarwin
-          && stdenv.buildPlatform.isx86_64
         then
           overrideCC stdenv gnat-bootstrap14
         else
