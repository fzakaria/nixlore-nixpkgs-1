From: "Adrien Cosson" <ad.cosson@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Take review into account
Date: Tue, 24 Jun 2025 14:13:37 +0000
Message-ID: <419580.patch.d5dae0aba2c2@nixpkgs.nixlore.dev>
In-Reply-To: <419580@nixpkgs.nixlore.dev>
References: <419580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419580/commits/d5dae0aba2c273f79e3d18bb5ba0f26e8a859e45
X-GitHub-Login: AdrienCos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git-stack/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/gi/git-stack/package.nix b/pkgs/by-name/gi/git-stack/package.nix
index a2df91c38d2c..7ffa01c3e0ab 100644
--- a/pkgs/by-name/gi/git-stack/package.nix
+++ b/pkgs/by-name/gi/git-stack/package.nix
@@ -21,6 +21,12 @@ rustPlatform.buildRustPackage rec {
   useFetchCargoVendor = true;
   cargoHash = "sha256-kjyJeKeFtETowTehQEjN58YoqYFUBt9yQlRIcNY0hso=";
 
+  buildInputs =
+    [ ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      zlib
+    ];
+
   # Many tests try to access the file system.
   doCheck = false;
 
@@ -28,12 +34,6 @@ rustPlatform.buildRustPackage rec {
     package = git-stack;
   };
 
-  buildInputs =
-    [ ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [
-      zlib
-    ];
-
   meta = {
     description = "Stacked branch management for Git";
     homepage = "https://github.com/gitext-rs/git-stack";
