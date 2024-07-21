From: "Bob van der Linden" <bobvanderlinden@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/11] ngrok: support phase hooks
Date: Sun, 21 Jul 2024 12:29:42 +0000
Message-ID: <328897.patch.1e841beae2f9@nixpkgs.nixlore.dev>
In-Reply-To: <328897@nixpkgs.nixlore.dev>
References: <328897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328897/commits/1e841beae2f99d83fdb05e63c85331da5c715bc8
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ng/ngrok/package.nix | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ng/ngrok/package.nix b/pkgs/by-name/ng/ngrok/package.nix
index ac5b19ab4c3f..5c290005e60d 100644
--- a/pkgs/by-name/ng/ngrok/package.nix
+++ b/pkgs/by-name/ng/ngrok/package.nix
@@ -22,12 +22,22 @@ stdenv.mkDerivation {
 
   sourceRoot = ".";
 
-  unpackPhase = "cp $src ngrok";
+  unpackPhase = ''
+    runHook preUnpack
+    cp $src ngrok
+    runHook postUnpack
+  '';
 
-  buildPhase = "chmod a+x ngrok";
+  buildPhase = ''
+    runHook preBuild
+    chmod a+x ngrok
+    runHook postBuild
+  '';
 
   installPhase = ''
+    runHook preInstall
     install -D ngrok $out/bin/ngrok
+    runHook postInstall
   '';
 
   passthru.updateScript = ./update.sh;
