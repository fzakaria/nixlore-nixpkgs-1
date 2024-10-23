From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/13] gtklock-userinfo-module: 3.0.0 -> 4.0.0
Date: Wed, 23 Oct 2024 08:27:48 +0000
Message-ID: <350671.patch.bd43c4d6c961@nixpkgs.nixlore.dev>
In-Reply-To: <350671@nixpkgs.nixlore.dev>
References: <350671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350671/commits/bd43c4d6c9614189864017469fd00b5dae006fea
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../gt/gtklock-userinfo-module/package.nix    | 31 ++++++++++++-------
 1 file changed, 19 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/gt/gtklock-userinfo-module/package.nix b/pkgs/by-name/gt/gtklock-userinfo-module/package.nix
index fdecaa9d0d8f..8bf94d73610e 100644
--- a/pkgs/by-name/gt/gtklock-userinfo-module/package.nix
+++ b/pkgs/by-name/gt/gtklock-userinfo-module/package.nix
@@ -2,24 +2,31 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  meson,
+  ninja,
   pkg-config,
   gtk3,
   glib,
   accountsservice,
+  gtklock,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "gtklock-userinfo-module";
-  version = "3.0.0";
+  version = "4.0.0";
 
   src = fetchFromGitHub {
     owner = "jovanlanik";
-    repo = pname;
-    rev = "v${version}";
-    hash = "sha256-gZ9TGARuWFGyWLROlJQWwiEtbzQC9rlG8NKxUuGh57c=";
+    repo = "gtklock-userinfo-module";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-d9S0Tj7aII2JQ5/PZmt8HaUIb5caoD4GND0PGvuRMn8=";
   };
 
-  nativeBuildInputs = [ pkg-config ];
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+  ];
 
   buildInputs = [
     gtk3
@@ -27,13 +34,13 @@ stdenv.mkDerivation rec {
     accountsservice
   ];
 
-  makeFlags = [ "PREFIX=$(out)" ];
+  passthru.tests.testModule = gtklock.testModule finalAttrs.finalPackage;
 
-  meta = with lib; {
+  meta = {
     description = "Gtklock module adding user info to the lockscreen";
     homepage = "https://github.com/jovanlanik/gtklock-userinfo-module";
-    license = licenses.gpl3Only;
-    maintainers = with maintainers; [ aleksana ];
-    platforms = platforms.linux;
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ aleksana ];
+    platforms = lib.platforms.linux;
   };
-}
+})
