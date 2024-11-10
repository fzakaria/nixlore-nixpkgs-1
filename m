From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] cargo-tauri: add `passthru.updateScript`
Date: Sun, 10 Nov 2024 20:44:18 +0000
Message-ID: <355062.patch.b13b5d4ef9f6@nixpkgs.nixlore.dev>
In-Reply-To: <355062@nixpkgs.nixlore.dev>
References: <355062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355062/commits/b13b5d4ef9f6fd6606d1c3a15bb91ad43e0d3f05
X-GitHub-Login: HannesGitH
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-tauri/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ca/cargo-tauri/package.nix b/pkgs/by-name/ca/cargo-tauri/package.nix
index 7b7b6eea50d4..9bf04585eac3 100644
--- a/pkgs/by-name/ca/cargo-tauri/package.nix
+++ b/pkgs/by-name/ca/cargo-tauri/package.nix
@@ -5,6 +5,7 @@
   rustPlatform,
   fetchFromGitHub,
   gtk4,
+  nix-update-script,
   openssl,
   pkg-config,
   webkitgtk_4_1,
@@ -47,6 +48,8 @@ rustPlatform.buildRustPackage rec {
     tests = {
       setupHooks = callPackage ./test-app.nix { };
     };
+
+    updateScript = nix-update-script { };
   };
 
   meta = {
