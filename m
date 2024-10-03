From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] cargo-tauri: rename `tests.setupHooks` to `tests.hook`
Date: Thu, 03 Oct 2024 23:51:37 +0000
Message-ID: <346277.patch.8bcce2b374cb@nixpkgs.nixlore.dev>
In-Reply-To: <346277@nixpkgs.nixlore.dev>
References: <346277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346277/commits/8bcce2b374cb11947e69bb1b1ca6fae743648e38
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just a nitpick. Meant to make the actual used value and the test name
consistent
---
 pkgs/by-name/ca/cargo-tauri/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ca/cargo-tauri/package.nix b/pkgs/by-name/ca/cargo-tauri/package.nix
index 1bc9e91ec45c..f6aba1adf8af 100644
--- a/pkgs/by-name/ca/cargo-tauri/package.nix
+++ b/pkgs/by-name/ca/cargo-tauri/package.nix
@@ -48,7 +48,7 @@ rustPlatform.buildRustPackage rec {
     hook = callPackage ./hook.nix { };
 
     tests = {
-      setupHooks = callPackage ./test-app.nix { };
+      hook = callPackage ./test-app.nix { };
       version = testers.testVersion { package = cargo-tauri; };
     };
 
