From: "Luke Worth" <luke.worth@bellroy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/20] refactor(extract-darwin-app): remove wrapBinary
Date: Fri, 05 Jul 2024 01:09:39 +0000
Message-ID: <324701.patch.8f10332216a1@nixpkgs.nixlore.dev>
In-Reply-To: <324701@nixpkgs.nixlore.dev>
References: <324701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324701/commits/8f10332216a16b3d14ad3312689aace8f4452e7d
X-GitHub-Login: lrworth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This parameter was always set to `true`, so remove the logic for it
being `false`.
---
 .../networking/browsers/chromium-bin/default.nix     |  1 -
 pkgs/build-support/extract-darwin-app/default.nix    | 12 ++----------
 2 files changed, 2 insertions(+), 11 deletions(-)

diff --git a/pkgs/applications/networking/browsers/chromium-bin/default.nix b/pkgs/applications/networking/browsers/chromium-bin/default.nix
index c8febfd84ab4..fccf8ec61c55 100644
--- a/pkgs/applications/networking/browsers/chromium-bin/default.nix
+++ b/pkgs/applications/networking/browsers/chromium-bin/default.nix
@@ -33,7 +33,6 @@ extractDarwinApp rec {
     sha256 = spec.sha256;
   };
 
-  wrapBinary = true;
   packageMeta = {
     description = "An open source web browser from Google";
     platforms = builtins.attrNames specs;
diff --git a/pkgs/build-support/extract-darwin-app/default.nix b/pkgs/build-support/extract-darwin-app/default.nix
index 31b86926ddd4..becd88eee80a 100644
--- a/pkgs/build-support/extract-darwin-app/default.nix
+++ b/pkgs/build-support/extract-darwin-app/default.nix
@@ -28,10 +28,6 @@
 , version
 , /** a nix path or derivation to be used as mkDerivation.src */
   src
-, /** Whether to use makeWrapper for the binary.
-    * For some packages symbolic links just don't work
-    */
-  wrapBinary ? false
 , /** The meta attribute passed to mkDerivation */
   packageMeta ? { }
 }:
@@ -40,7 +36,7 @@ stdenv.mkDerivation
   # the unpack phase requires only one folder
 {
   inherit pname version src;
-  nativeBuildInputs = (lib.optional wrapBinary makeWrapper) ++ [ undmg ];
+  nativeBuildInputs = [ makeWrapper undmg ];
 
   installPhase = ''
     appDir="$out/Applications/${appName}.app"
@@ -59,11 +55,7 @@ stdenv.mkDerivation
     fi
 
     # Make application available in bin/
-    if [[ "${toString wrapBinary}" = "1" ]] ; then
-      makeWrapper $binDir/${binaryName} $out/bin/${pname}
-    else
-      ln -s $binDir/${binaryName} $out/bin
-    fi
+    makeWrapper $binDir/${binaryName} $out/bin/${pname}
   '';
 
   meta = {
