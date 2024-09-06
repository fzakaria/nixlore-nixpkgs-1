From: =?utf-8?q?Jos=C3=A9_Luis_Lafuente?= <jl@lafuente.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openjdk22: add version test
Date: Fri, 06 Sep 2024 14:58:11 +0000
Message-ID: <340117.patch.b839e6963fa9@nixpkgs.nixlore.dev>
In-Reply-To: <340117@nixpkgs.nixlore.dev>
References: <340117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340117/commits/b839e6963fa9b309e76f16b4f72435c398e38772
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/openjdk/22.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/compilers/openjdk/22.nix b/pkgs/development/compilers/openjdk/22.nix
index 18ab52f089d3..b022e492e3f9 100644
--- a/pkgs/development/compilers/openjdk/22.nix
+++ b/pkgs/development/compilers/openjdk/22.nix
@@ -42,6 +42,7 @@
 , gtk3
 , glib
 , writeShellScript
+, versionCheckHook
 }:
 
 let
@@ -254,6 +255,13 @@ stdenv.mkDerivation (finalAttrs: {
   pos = __curPos;
   meta = import ./meta.nix lib featureVersion;
 
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  versionCheckProgram = "${placeholder "out"}/bin/java";
+
+  doInstallCheck = true;
+
   passthru = {
     updateScript =
       let
