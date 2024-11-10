From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] cargo-tauri: rename `tests.setupHooks` to `tests.hook`
Date: Sun, 10 Nov 2024 20:44:20 +0000
Message-ID: <355062.patch.98aff2e946c2@nixpkgs.nixlore.dev>
In-Reply-To: <355062@nixpkgs.nixlore.dev>
References: <355062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355062/commits/98aff2e946c299e70470c2dab8d2022bf55bb74c
X-GitHub-Login: HannesGitH
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just a nitpick. Meant to make the actual used value and the test name
consistent
---
 pkgs/by-name/ca/cargo-tauri/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ca/cargo-tauri/package.nix b/pkgs/by-name/ca/cargo-tauri/package.nix
index 3cc9ded50a33..441ef0954f49 100644
--- a/pkgs/by-name/ca/cargo-tauri/package.nix
+++ b/pkgs/by-name/ca/cargo-tauri/package.nix
@@ -48,7 +48,7 @@ rustPlatform.buildRustPackage rec {
     hook = callPackage ./hook.nix { };
 
     tests = {
-      setupHooks = callPackage ./test-app.nix { };
+      hook = callPackage ./test-app.nix { };
       version = testers.testVersion { package = cargo-tauri; };
     };
 
