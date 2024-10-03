From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] cargo-tauri: add version test
Date: Thu, 03 Oct 2024 23:51:36 +0000
Message-ID: <346277.patch.ba6b52658df4@nixpkgs.nixlore.dev>
In-Reply-To: <346277@nixpkgs.nixlore.dev>
References: <346277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346277/commits/ba6b52658df414391ec5f2103c84cbf746cf2ae9
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-tauri/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ca/cargo-tauri/package.nix b/pkgs/by-name/ca/cargo-tauri/package.nix
index fb77760154cc..1bc9e91ec45c 100644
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
 
     updateScript = nix-update-script {
