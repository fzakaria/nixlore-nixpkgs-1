From: "Sven Over" <sven@svenover.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spr: 1.3.4 -> 1.3.6
Date: Sun, 27 Apr 2025 21:47:45 +0000
Message-ID: <402375.patch.34f9ecd3e165@nixpkgs.nixlore.dev>
In-Reply-To: <402375@nixpkgs.nixlore.dev>
References: <402375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402375/commits/34f9ecd3e165a91f1f85ce1dcf94a43720ec4fdf
X-GitHub-Login: spacedentist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/spr/default.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/tools/spr/default.nix b/pkgs/development/tools/spr/default.nix
index 32a52fc2315e..387a693ff9c1 100644
--- a/pkgs/development/tools/spr/default.nix
+++ b/pkgs/development/tools/spr/default.nix
@@ -2,23 +2,27 @@
   lib,
   rustPlatform,
   fetchCrate,
+  pkg-config,
+  openssl,
   Security,
   stdenv,
 }:
 
 rustPlatform.buildRustPackage rec {
   pname = "spr";
-  version = "1.3.4";
+  version = "1.3.6";
 
   src = fetchCrate {
     inherit pname version;
-    hash = "sha256-lsdWInJWcofwU3P4vAWcLQeZuV3Xn1z30B7mhODJ4Vc=";
+    hash = "sha256-PrqDWrbGH80ByxK5S7Q1lpF+BGujqP6ilFM/6TqKSZ0=";
   };
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-4fYQM+GQ5yqES8HQ23ft4wfM5mwDdcWuE5Ed2LST9Gw=";
+  cargoHash = "sha256-bzxcqYy0gWLGfm2JokabQvBFRhXv4ywDYdzxmG1nDac=";
 
-  buildInputs = lib.optional stdenv.hostPlatform.isDarwin Security;
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [ openssl ] ++ lib.optional stdenv.hostPlatform.isDarwin Security;
 
   meta = with lib; {
     description = "Submit pull requests for individual, amendable, rebaseable commits to GitHub";
