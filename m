From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 068/100] baidupcs-go: 3.9.5-unstable-2024-06-23 -> 3.9.7
Date: Wed, 15 Jan 2025 21:17:52 +0000
Message-ID: <374142.patch.da10909dbb37@nixpkgs.nixlore.dev>
In-Reply-To: <374142@nixpkgs.nixlore.dev>
References: <374142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374142/commits/da10909dbb37fda0dfb02d5f1c6c08fd465ea8dc
X-GitHub-Login: HarisDotParis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/baidupcs-go/package.nix | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ba/baidupcs-go/package.nix b/pkgs/by-name/ba/baidupcs-go/package.nix
index fbd1861e7c50..f939d674d703 100644
--- a/pkgs/by-name/ba/baidupcs-go/package.nix
+++ b/pkgs/by-name/ba/baidupcs-go/package.nix
@@ -1,20 +1,23 @@
 {
   fetchFromGitHub,
-  buildGo122Module,
+  buildGoModule,
   lib,
   versionCheckHook,
 }:
-buildGo122Module rec {
+
+buildGoModule rec {
   pname = "baidupcs-go";
-  version = "3.9.5-unstable-2024-06-23";
+  version = "3.9.7";
+
   src = fetchFromGitHub {
     owner = "qjfoidnh";
     repo = "BaiduPCS-Go";
-    rev = "5612fc337b9556ed330274987a2f876961639cff";
-    hash = "sha256-4mCJ5gVHjjvR6HNo47NTJvQEu7cdZZMfO8qQA7Kqzqo=";
+    rev = "v${version}";
+    hash = "sha256-C88q2tNNuX+tIvYKHbRE76xfPe81UHqfezyRXzrxzlc=";
   };
 
   vendorHash = "sha256-msTlXtidxLTe3xjxTOWCqx/epFT0XPdwGPantDJUGpc=";
+
   doCheck = false;
 
   ldflags = [
