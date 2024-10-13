From: "Tomo" <tomodachi94@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] craftos-pc: enable parallel building, remove redundant buildPhase
Date: Sun, 13 Oct 2024 22:19:12 +0000
Message-ID: <348367.patch.d278be364386@nixpkgs.nixlore.dev>
In-Reply-To: <348367@nixpkgs.nixlore.dev>
References: <348367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348367/commits/d278be3643863e1b70fcb9d1f1bad83b9c58e14b
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cr/craftos-pc/package.nix | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/cr/craftos-pc/package.nix b/pkgs/by-name/cr/craftos-pc/package.nix
index 7d0bf551a38d..ad795e1c6d87 100644
--- a/pkgs/by-name/cr/craftos-pc/package.nix
+++ b/pkgs/by-name/cr/craftos-pc/package.nix
@@ -64,6 +64,8 @@ stdenv.mkDerivation rec {
   ];
   strictDeps = true;
 
+  enableParallelBuilding = true;
+
   outputs = [
     "out"
     "dev"
@@ -75,12 +77,6 @@ stdenv.mkDerivation rec {
     make -C craftos2-lua ${if stdenv.hostPlatform.isDarwin then "macosx" else "linux"}
   '';
 
-  buildPhase = ''
-    runHook preBuild
-    make
-    runHook postBuild
-  '';
-
   patches = [
     # fix includes of poco headers
     # https://github.com/MCJack123/craftos2/issues/391
