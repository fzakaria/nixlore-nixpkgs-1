From: "Tomodachi94" <tomodachi94@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] jing-trang: migrate to ant setup hook
Date: Tue, 19 Nov 2024 05:55:32 +0000
Message-ID: <357162.patch.5916c7fb970c@nixpkgs.nixlore.dev>
In-Reply-To: <357162@nixpkgs.nixlore.dev>
References: <357162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357162/commits/5916c7fb970c1bbcbd09cfcd32a44dd9aa940da4
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ji/jing-trang/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/ji/jing-trang/package.nix b/pkgs/by-name/ji/jing-trang/package.nix
index d30d0438c4ea..66190692e6e0 100644
--- a/pkgs/by-name/ji/jing-trang/package.nix
+++ b/pkgs/by-name/ji/jing-trang/package.nix
@@ -25,6 +25,7 @@ stdenv.mkDerivation rec {
   buildInputs = [
     jdk_headless
     ant
+    ant.hook
     saxon
   ];
 
@@ -34,8 +35,6 @@ stdenv.mkDerivation rec {
     ./no-git-during-build.patch
   ];
 
-  preBuild = "ant";
-
   installPhase = ''
     mkdir -p "$out"/{share/java,bin}
     cp ./build/*.jar ./lib/resolver.jar "$out/share/java/"
