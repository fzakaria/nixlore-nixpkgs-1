From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] openclonk: remove cmakeFlags for gcc-unwrapped
Date: Sat, 03 May 2025 10:40:46 +0000
Message-ID: <403871.patch.9e83b2af85af@nixpkgs.nixlore.dev>
In-Reply-To: <403871@nixpkgs.nixlore.dev>
References: <403871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403871/commits/9e83b2af85afed151219dc8c4b210012352fa075
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works without them, too.
---
 pkgs/by-name/op/openclonk/package.nix | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/pkgs/by-name/op/openclonk/package.nix b/pkgs/by-name/op/openclonk/package.nix
index 92d9ada39a5b..4d8961fff82a 100644
--- a/pkgs/by-name/op/openclonk/package.nix
+++ b/pkgs/by-name/op/openclonk/package.nix
@@ -12,8 +12,6 @@
   ninja,
   pkg-config,
 
-  gcc-unwrapped,
-
   # buildInputs
   curl,
   freealut,
@@ -95,11 +93,6 @@ stdenv.mkDerivation {
     tinyxml
   ];
 
-  cmakeFlags = [
-    "-DCMAKE_AR=${gcc-unwrapped}/bin/gcc-ar"
-    "-DCMAKE_RANLIB=${gcc-unwrapped}/bin/gcc-ranlib"
-  ];
-
   cmakeBuildType = "RelWithDebInfo";
 
   meta = with lib; {
