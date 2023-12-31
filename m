From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] codeium: fix build
Date: Sun, 31 Dec 2023 11:08:26 +0000
Message-ID: <277892.patch.5281946ce9c8@nixpkgs.nixlore.dev>
In-Reply-To: <277892@nixpkgs.nixlore.dev>
References: <277892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277892/commits/5281946ce9c82e5fc5b8b5df0007628fb2e97621
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/codeium/package.nix | 25 +++++++++++++++----------
 1 file changed, 15 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/co/codeium/package.nix b/pkgs/by-name/co/codeium/package.nix
index d33c111bfa19..db74da7aef37 100644
--- a/pkgs/by-name/co/codeium/package.nix
+++ b/pkgs/by-name/co/codeium/package.nix
@@ -1,4 +1,4 @@
-{ stdenv, lib, fetchurl, gzip, autoPatchelfHook }:
+{ stdenv, lib, fetchurl, gzip, autoPatchelfHook, darwin }:
 let
 
   inherit (stdenv.hostPlatform) system;
@@ -14,9 +14,9 @@ let
 
   hash = {
     x86_64-linux = "sha256-t+PM6ZYj/Lrho2wEiu+EUC27ApBPXyp78uoDUolov+4=";
-    aarch64-linux = "sha256-XdPsfhH4P9rWRC1+weSdRvCvCp8EETIN+QWHYIFh5w8=";
+    aarch64-linux = "";
     x86_64-darwin = "sha256-p9eDWtvxLipjcQnv35SMo9qRWJFEJN+gd+dzA/7LuHY=";
-    aarch64-darwin = "sha256-rlq5NG1nqAfrveLpH79edvTdPjlmigsjycqz99+Mb2I=";
+    aarch64-darwin = "";
   }.${system} or throwSystem;
 
   bin = "$out/bin/codeium_language_server";
@@ -33,17 +33,22 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [ gzip ] ++ lib.optionals stdenv.isLinux [ autoPatchelfHook ];
 
+  # buildInputs = lib.optionals stdenv.isDarwin (with darwin.apple_sdk.frameworks; [
+  #   CoreFoundation
+  #   CoreServices
+  # ]);
+
   dontUnpack = true;
   dontConfigure = true;
   dontBuild = true;
 
-  installPhase = ''
-    runHook preInstall
-    mkdir -p $out/bin
-    gzip -dc $src > ${bin}
-    chmod +x ${bin}
-    runHook postInstall
-  '';
+  # installPhase = ''
+  #   runHook preInstall
+  #   mkdir -p $out/bin
+  #   gzip -dc $src > ${bin}
+  #   chmod +x ${bin}
+  #   runHook postInstall
+  # '';
 
   passthru.updateScript = ./update.sh;
 
