From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] cargo-tauri: add version test
Date: Sun, 10 Nov 2024 20:44:19 +0000
Message-ID: <355062.patch.ce41572f41b3@nixpkgs.nixlore.dev>
In-Reply-To: <355062@nixpkgs.nixlore.dev>
References: <355062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355062/commits/ce41572f41b36885bd6eb6caff169cb04195a971
X-GitHub-Login: HannesGitH
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-tauri/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ca/cargo-tauri/package.nix b/pkgs/by-name/ca/cargo-tauri/package.nix
index 9bf04585eac3..3cc9ded50a33 100644
--- a/pkgs/by-name/ca/cargo-tauri/package.nix
+++ b/pkgs/by-name/ca/cargo-tauri/package.nix
@@ -4,10 +4,12 @@
   callPackage,
   rustPlatform,
   fetchFromGitHub,
+  cargo-tauri,
   gtk4,
   nix-update-script,
   openssl,
   pkg-config,
+  testers,
   webkitgtk_4_1,
 }:
 
@@ -47,6 +49,7 @@ rustPlatform.buildRustPackage rec {
 
     tests = {
       setupHooks = callPackage ./test-app.nix { };
+      version = testers.testVersion { package = cargo-tauri; };
     };
 
     updateScript = nix-update-script { };
