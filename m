From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] j: remove tests
Date: Mon, 29 Jan 2024 03:32:06 +0000
Message-ID: <284672.patch.482d4fcbe08e@nixpkgs.nixlore.dev>
In-Reply-To: <284672@nixpkgs.nixlore.dev>
References: <284672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284672/commits/482d4fcbe08e80d7d71ae71e08ba169249ce50e9
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It makes no sense to create tests that will not run.
---
 pkgs/by-name/j/j/package.nix | 19 ++++++++-----------
 1 file changed, 8 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/j/j/package.nix b/pkgs/by-name/j/j/package.nix
index b0f171f424b4..3ef7b05402c9 100644
--- a/pkgs/by-name/j/j/package.nix
+++ b/pkgs/by-name/j/j/package.nix
@@ -17,13 +17,18 @@ stdenv.mkDerivation rec {
     hash = "sha256-QRQhE8138+zaGQOdq9xUOrifkVIprzbJWbmMK+WhEOU=";
   };
 
-  nativeBuildInputs = [ which ];
-  buildInputs = [ gmp ];
-
   patches = [
     ./0000-fix-install-path.patch
   ];
 
+  nativeBuildInputs = [
+    which
+  ];
+
+  buildInputs = [
+    gmp
+  ];
+
   enableParallelBuilding = true;
 
   dontConfigure = true;
@@ -61,14 +66,6 @@ stdenv.mkDerivation rec {
     runHook postInstall
   '';
 
-  doInstallCheck = false; # The "gregex" test fails due to not finding PCRE2
-
-  installCheckPhase = ''
-    runHook preInstallCheck
-    HOME="$TMPDIR" $out/bin/jconsole -lib $out/bin/libj* script/testga.ijs
-    runHook postInstallCheck
-  '';
-
   meta = {
     homepage = "https://jsoftware.com/";
     description = "J programming language, an ASCII-based APL successor";
