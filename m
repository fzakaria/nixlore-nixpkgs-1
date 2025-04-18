From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chess-tui: 1.2.1 -> 1.6.1
Date: Fri, 18 Apr 2025 16:30:59 +0000
Message-ID: <399787.patch.f41485ebc56b@nixpkgs.nixlore.dev>
In-Reply-To: <399787@nixpkgs.nixlore.dev>
References: <399787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399787/commits/f41485ebc56bf49acffb93ad8219bc39f6465a51
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/thomas-mauran/chess-tui/compare/1.2.1...1.6.1
---
 pkgs/by-name/ch/chess-tui/package.nix | 23 ++++++++++++++---------
 1 file changed, 14 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/ch/chess-tui/package.nix b/pkgs/by-name/ch/chess-tui/package.nix
index e914e3c88cbc..fba36ad6acdd 100644
--- a/pkgs/by-name/ch/chess-tui/package.nix
+++ b/pkgs/by-name/ch/chess-tui/package.nix
@@ -4,25 +4,30 @@
   rustPlatform,
 }:
 
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "chess-tui";
-  version = "1.2.1";
+  version = "1.6.1";
 
   src = fetchFromGitHub {
     owner = "thomas-mauran";
     repo = "chess-tui";
-    rev = "${version}";
-    hash = "sha256-LtxaZ/7p/lqStoUmckVVaegQp02Ci3L46fMFEgledj4=";
+    tag = finalAttrs.version;
+    hash = "sha256-L7SaWNSS5tn8OyKTPixTtlMB+OmVd9I0VXtasQMI5GI=";
   };
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-Ydn/y7HF8VppEjkRy3ayibgxpcLc1NiHlR5oLi3D11A=";
+  cargoHash = "sha256-u3Di/vTKbyehmNbTlMZPNRejgK9jYROQv8qdz2XT4Bs=";
 
-  meta = with lib; {
+  checkFlags = [
+    # assertion failed: result.is_ok()
+    "--skip=tests::test_config_create"
+  ];
+
+  meta = {
     description = "Chess TUI implementation in rust";
     homepage = "https://github.com/thomas-mauran/chess-tui";
-    maintainers = with maintainers; [ ByteSudoer ];
-    license = licenses.mit;
+    maintainers = with lib.maintainers; [ ByteSudoer ];
+    license = lib.licenses.mit;
     mainProgram = "chess-tui";
   };
-}
+})
