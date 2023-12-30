From: "Guanpeng Xu" <herberteuler@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/23] yourkit-java: reformat let
Date: Sat, 30 Dec 2023 23:21:24 +0000
Message-ID: <277811.patch.7fc8aa0d52ec@nixpkgs.nixlore.dev>
In-Reply-To: <277811@nixpkgs.nixlore.dev>
References: <277811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277811/commits/7fc8aa0d52ec74f6635f79dee0c7ea94267acd19
X-GitHub-Login: herberteuler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/yourkit-java/default.nix | 17 ++++++++++-------
 1 file changed, 10 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/tools/yourkit-java/default.nix b/pkgs/development/tools/yourkit-java/default.nix
index 2a9cd4b4f43a..d39fa86d9409 100644
--- a/pkgs/development/tools/yourkit-java/default.nix
+++ b/pkgs/development/tools/yourkit-java/default.nix
@@ -3,13 +3,16 @@
 , stdenv
 , jdk17
 }:
-let jre = jdk17;
-    vPath = v: lib.elemAt (lib.splitString "-" v) 0;
-    arch = if stdenv.targetPlatform.system == "x86_64-linux"
-           then "x64"
-           else if stdenv.targetPlatform.system == "aarch64-linux"
-           then "arm64"
-           else throw "Unsupported system";
+let
+  jre = jdk17;
+
+  vPath = v: lib.elemAt (lib.splitString "-" v) 0;
+
+  arch = if stdenv.targetPlatform.system == "x86_64-linux"
+         then "x64"
+         else if stdenv.targetPlatform.system == "aarch64-linux"
+         then "arm64"
+         else throw "Unsupported system";
 in
 stdenv.mkDerivation rec {
   pname = "YourKit-JavaProfiler";
