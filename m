From: "lcscosta" <lcscosta@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] Added a pnpm patch with supported architectures
Date: Fri, 01 Dec 2023 17:43:37 +0000
Message-ID: <271493.patch.848777bb4376@nixpkgs.nixlore.dev>
In-Reply-To: <271493@nixpkgs.nixlore.dev>
References: <271493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271493/commits/848777bb437600d45776d5b3d1ba36ed9fb345bb
X-GitHub-Login: lcscosta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/en/en-croissant/package.nix | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/en/en-croissant/package.nix b/pkgs/by-name/en/en-croissant/package.nix
index f7dcc2cbe818..97e7209da17c 100644
--- a/pkgs/by-name/en/en-croissant/package.nix
+++ b/pkgs/by-name/en/en-croissant/package.nix
@@ -42,6 +42,18 @@ stdenv.mkDerivation rec {
       cacert
     ];
 
+    pnpmPatch = builtins.toJSON {
+      pnpm.supportedArchitectures = {
+        os = [ "linux" ];
+        cpu = [ "x64" "arm64" ];
+      };
+    };
+
+    postPatch = ''
+      mv package.json package.json.orig
+      jq --raw-output ". * $pnpmPatch" package.json.orig > package.json
+    '';
+
     installPhase = ''
       export HOME=$(mktemp -d)
       pnpm config set store-dir $out
@@ -58,7 +70,7 @@ stdenv.mkDerivation rec {
 
     dontFixup = true;
     outputHashMode = "recursive";
-    outputHash = "sha256-DTsT30o2BcXqqQW7uKtIexGoPT1KTxqPgDxOh+16olY=";
+    outputHash = "sha256-VfX5333MYqjCI2+8cTlr6313TojDFSYlytYb0Us2olA=";
   };
 
   cargoDeps = rustPlatform.importCargoLock {
