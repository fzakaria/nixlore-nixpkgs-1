From: "Guanpeng Xu" <herberteuler@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/23] yourkit-java: simplify the definition of arch
Date: Sat, 30 Dec 2023 23:21:26 +0000
Message-ID: <277811.patch.9283dcc91df8@nixpkgs.nixlore.dev>
In-Reply-To: <277811@nixpkgs.nixlore.dev>
References: <277811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277811/commits/9283dcc91df816cb29f39c9fade5c1d8ea477f6e
X-GitHub-Login: herberteuler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/yourkit-java/default.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/tools/yourkit-java/default.nix b/pkgs/development/tools/yourkit-java/default.nix
index 22b446afb948..3d872d5e50b9 100644
--- a/pkgs/development/tools/yourkit-java/default.nix
+++ b/pkgs/development/tools/yourkit-java/default.nix
@@ -8,11 +8,10 @@
 let
   vPath = v: lib.elemAt (lib.splitString "-" v) 0;
 
-  arch = if stdenv.targetPlatform.system == "x86_64-linux"
-         then "x64"
-         else if stdenv.targetPlatform.system == "aarch64-linux"
-         then "arm64"
-         else throw "Unsupported system";
+  arch = let inherit (stdenv.targetPlatform) system;
+         in if system == "x86_64-linux" then "x64"
+            else if system == "aarch64=linux" then "arm64"
+            else throw "Unsupported system";
 
   desktopItem = makeDesktopItem {
     name = "Yourkit JavaProfiler";
