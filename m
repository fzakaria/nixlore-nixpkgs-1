From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ruplacer: 0.9.0 -> 0.10.0
Date: Sat, 30 Nov 2024 16:15:24 +0000
Message-ID: <360475.patch.8d2f58226f55@nixpkgs.nixlore.dev>
In-Reply-To: <360475@nixpkgs.nixlore.dev>
References: <360475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360475/commits/8d2f58226f558605bcefe3d601098529aa5acfaa
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/ruplacer/default.nix | 20 +++++++++++---------
 pkgs/top-level/all-packages.nix      |  4 +---
 2 files changed, 12 insertions(+), 12 deletions(-)

diff --git a/pkgs/tools/text/ruplacer/default.nix b/pkgs/tools/text/ruplacer/default.nix
index be4d46facc23..5f7d766089a2 100644
--- a/pkgs/tools/text/ruplacer/default.nix
+++ b/pkgs/tools/text/ruplacer/default.nix
@@ -1,25 +1,27 @@
-{ lib, stdenv, fetchFromGitHub, rustPlatform, Security }:
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+}:
 
 rustPlatform.buildRustPackage rec {
   pname = "ruplacer";
-  version = "0.9.0";
+  version = "0.10.0";
 
   src = fetchFromGitHub {
     owner = "TankerHQ";
     repo = pname;
     rev = "v${version}";
-    sha256 = "sha256-N71oiOlhMMDq0VhujV4SgnnKMQRi5SdplrTjK2vyhUE=";
+    sha256 = "sha256-Zvbb9pQpxbJZi0qcDU6f2jEgavl9cA7gIYU7NRXZ9fc=";
   };
 
-  cargoHash = "sha256-EyLompGEin12q6SC1M1D0QsE42HVEq5O/E99qi54cGo=";
+  cargoHash = "sha256-vdq2nEFhvteQEqEZNbSegivvkU6cTxSmZLc6oaxLkwY=";
 
-  buildInputs = (lib.optional stdenv.hostPlatform.isDarwin Security);
-
-  meta = with lib; {
+  meta = {
     description = "Find and replace text in source files";
     mainProgram = "ruplacer";
     homepage = "https://github.com/TankerHQ/ruplacer";
-    license = [ licenses.bsd3 ];
-    maintainers = with maintainers; [ Br1ght0ne ];
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ Br1ght0ne ];
   };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e6d18c1a3849..35a0825b2506 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5153,9 +5153,7 @@ with pkgs;
 
   ruby-lsp = rubyPackages.ruby-lsp;
 
-  ruplacer = callPackage ../tools/text/ruplacer {
-    inherit (darwin.apple_sdk.frameworks) Security;
-  };
+  ruplacer = callPackage ../tools/text/ruplacer { };
 
   rust-motd = callPackage ../tools/misc/rust-motd {
     inherit (darwin.apple_sdk.frameworks) Security;
