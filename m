From: "Lan Tian" <xuyh0120@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] baidupcs-go: 3.9.5 -> 3.9.5-unstable-2024-06-23
Date: Tue, 12 Nov 2024 06:08:16 +0000
Message-ID: <355356.patch.49f511eb5541@nixpkgs.nixlore.dev>
In-Reply-To: <355356@nixpkgs.nixlore.dev>
References: <355356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355356/commits/49f511eb5541bbbcc8194250bc9580e14d78308e
X-GitHub-Login: xddxdd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/baidupcs-go/package.nix | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ba/baidupcs-go/package.nix b/pkgs/by-name/ba/baidupcs-go/package.nix
index bc02fbf83729..42ef4255d7c0 100644
--- a/pkgs/by-name/ba/baidupcs-go/package.nix
+++ b/pkgs/by-name/ba/baidupcs-go/package.nix
@@ -1,22 +1,26 @@
 {
+  fetchFromGitHub,
   buildGo122Module,
   lib,
-  fetchFromGitHub,
   versionCheckHook,
 }:
 buildGo122Module rec {
   pname = "baidupcs-go";
-  version = "3.9.5";
+  version = "3.9.5-unstable-2024-06-23";
   src = fetchFromGitHub {
     owner = "qjfoidnh";
     repo = "BaiduPCS-Go";
-    rev = "v${version}";
-    hash = "sha256-zNodRQzflOOB3hAeq4KbjRFlHQwknVy+4ucipUcoufY=";
+    rev = "5612fc337b9556ed330274987a2f876961639cff";
+    hash = "sha256-4mCJ5gVHjjvR6HNo47NTJvQEu7cdZZMfO8qQA7Kqzqo=";
   };
 
   vendorHash = "sha256-msTlXtidxLTe3xjxTOWCqx/epFT0XPdwGPantDJUGpc=";
   doCheck = false;
 
+  ldflags = [
+    "-X main.Version=${version}"
+  ];
+
   nativeInstallCheckInputs = [
     versionCheckHook
   ];
@@ -24,10 +28,10 @@ buildGo122Module rec {
   versionCheckProgram = "${placeholder "out"}/bin/${meta.mainProgram}";
 
   meta = {
+    mainProgram = "BaiduPCS-Go";
     maintainers = with lib.maintainers; [ xddxdd ];
     description = "Baidu Netdisk commandline client, mimicking Linux shell file handling commands";
     homepage = "https://github.com/qjfoidnh/BaiduPCS-Go";
     license = lib.licenses.asl20;
-    mainProgram = "BaiduPCS-Go";
   };
 }
