From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] cargo-tauri: add `passthru.updateScript`
Date: Thu, 03 Oct 2024 23:51:35 +0000
Message-ID: <346277.patch.201e1ebab7c9@nixpkgs.nixlore.dev>
In-Reply-To: <346277@nixpkgs.nixlore.dev>
References: <346277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346277/commits/201e1ebab7c99b7c825344a92231ef7c198ebc45
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-tauri/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/ca/cargo-tauri/package.nix b/pkgs/by-name/ca/cargo-tauri/package.nix
index 11492be82751..fb77760154cc 100644
--- a/pkgs/by-name/ca/cargo-tauri/package.nix
+++ b/pkgs/by-name/ca/cargo-tauri/package.nix
@@ -48,6 +48,13 @@ rustPlatform.buildRustPackage rec {
     tests = {
       setupHooks = callPackage ./test-app.nix { };
     };
+
+    updateScript = nix-update-script {
+      extraArgs = [
+        "--version-regex"
+        "tauri-v(.*)"
+      ];
+    };
   };
 
   meta = {
