From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] orthanc: add `outputs`
Date: Wed, 19 Mar 2025 19:36:03 +0000
Message-ID: <391361.patch.9fccd07c899c@nixpkgs.nixlore.dev>
In-Reply-To: <391361@nixpkgs.nixlore.dev>
References: <391361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391361/commits/9fccd07c899c1cfb79a421130ecaa2076a97092b
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/or/orthanc/package.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/by-name/or/orthanc/package.nix b/pkgs/by-name/or/orthanc/package.nix
index 292338d09451..8865b8815c5c 100644
--- a/pkgs/by-name/or/orthanc/package.nix
+++ b/pkgs/by-name/or/orthanc/package.nix
@@ -41,6 +41,12 @@ stdenv.mkDerivation (finalAttrs: {
     ./add-missing-include.patch
   ];
 
+  outputs = [
+    "out"
+    "dev"
+    "doc"
+  ];
+
   sourceRoot = "${finalAttrs.src.name}/OrthancServer";
 
   nativeBuildInputs = [
@@ -98,6 +104,12 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "USE_SYSTEM_ZLIB" true)
   ];
 
+  postInstall = ''
+    mkdir -p $doc/share/doc/orthanc
+    cp -r $src/OrthancServer/Resources/Samples $doc/share/doc/orthanc/Samples
+    cp -r $src/OrthancServer/Plugins/Samples $doc/share/doc/orthanc/OrthancPluginSamples
+  '';
+
   nativeInstallCheckInputs = [
     versionCheckHook
   ];
