From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lensfun: fix cross compilation
Date: Sat, 21 Dec 2024 16:29:00 +0000
Message-ID: <367152.patch.701b956e7a08@nixpkgs.nixlore.dev>
In-Reply-To: <367152@nixpkgs.nixlore.dev>
References: <367152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367152/commits/701b956e7a0811c2699b4949ca34ad79c04b0f0c
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/le/lensfun/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/le/lensfun/package.nix b/pkgs/by-name/le/lensfun/package.nix
index da8c954c44ab..0172b7230483 100644
--- a/pkgs/by-name/le/lensfun/package.nix
+++ b/pkgs/by-name/le/lensfun/package.nix
@@ -8,6 +8,7 @@
   libpng,
   cmake,
   python3,
+  python3Packages,
 }:
 
 let
@@ -50,8 +51,8 @@ stdenv.mkDerivation {
     cmake
     pkg-config
     python3
-    python3.pkgs.setuptools
-    python3.pkgs.lxml # For the db converison
+    python3Packages.setuptools
+    python3Packages.lxml # For the db converison
   ];
 
   buildInputs = [
