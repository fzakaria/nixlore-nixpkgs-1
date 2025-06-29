From: "Adrien Cosson" <ad.cosson@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-stack: add zlib to build input to fix darwin build (#419580)
Date: Sun, 29 Jun 2025 16:27:55 +0000
Message-ID: <421043.patch.2639e8f1c4cf@nixpkgs.nixlore.dev>
In-Reply-To: <421043@nixpkgs.nixlore.dev>
References: <421043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421043/commits/2639e8f1c4cf9d8a3d6a6b970679dd701efa56b2
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* git-stack: add zlib to build input to fix darwin build

The version 0.10.18 of the package, introduced in 25.05, broke the build
for `darwin` systems, due to a missing dependency on `zlib.h`.

Inspired by https://github.com/NixOS/nixpkgs/pull/366745

* Take review into account

(cherry picked from commit 64adabab6c724b654be6ae61c5cb152231fb2928)
---
 pkgs/by-name/gi/git-stack/package.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/gi/git-stack/package.nix b/pkgs/by-name/gi/git-stack/package.nix
index f5e23de6893a..74208f43cdf7 100644
--- a/pkgs/by-name/gi/git-stack/package.nix
+++ b/pkgs/by-name/gi/git-stack/package.nix
@@ -4,8 +4,9 @@
   rustPlatform,
   testers,
   git-stack,
+  stdenv,
+  zlib,
 }:
-
 rustPlatform.buildRustPackage rec {
   pname = "git-stack";
   version = "0.10.18";
@@ -20,6 +21,12 @@ rustPlatform.buildRustPackage rec {
   useFetchCargoVendor = true;
   cargoHash = "sha256-338iRd6zoy2O55sZ0h+s6i8kg4yXFBowRQLge9R9Bqs=";
 
+  buildInputs =
+    [ ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      zlib
+    ];
+
   # Many tests try to access the file system.
   doCheck = false;
 
