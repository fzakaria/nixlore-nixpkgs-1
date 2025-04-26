From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] mkspiffs: add versionCheckHook
Date: Sat, 26 Apr 2025 01:14:15 +0000
Message-ID: <401924.patch.e681e6050a46@nixpkgs.nixlore.dev>
In-Reply-To: <401924@nixpkgs.nixlore.dev>
References: <401924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401924/commits/e681e6050a46ab832b87cdddfa9cb14873138c45
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/filesystems/mkspiffs/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/tools/filesystems/mkspiffs/default.nix b/pkgs/tools/filesystems/mkspiffs/default.nix
index 0d19a8f1db23..00b0da851e0c 100644
--- a/pkgs/tools/filesystems/mkspiffs/default.nix
+++ b/pkgs/tools/filesystems/mkspiffs/default.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   pkgsBuildHost,
+  versionCheckHook,
 }:
 
 # Changing the variables CPPFLAGS and BUILD_CONFIG_NAME can be done by
@@ -45,6 +46,9 @@ stdenv.mkDerivation (finalAttrs: {
     install -Dm755 -t $out/bin mkspiffs
   '';
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
   meta = {
     description = "Tool to build and unpack SPIFFS images";
     license = lib.licenses.mit;
