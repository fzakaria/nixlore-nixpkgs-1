From: "Phani Rithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pagefind: use stdenv.buildPlatform.isDarwin
Date: Fri, 04 Oct 2024 07:42:19 +0000
Message-ID: <346364.patch.58934d417003@nixpkgs.nixlore.dev>
In-Reply-To: <346364@nixpkgs.nixlore.dev>
References: <346364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346364/commits/58934d417003b7545eb85aa534c12c4cb52ecf0e
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/pagefind/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/pagefind/default.nix b/pkgs/applications/misc/pagefind/default.nix
index 9b616010dc30..8caf7c0fbe17 100644
--- a/pkgs/applications/misc/pagefind/default.nix
+++ b/pkgs/applications/misc/pagefind/default.nix
@@ -123,7 +123,7 @@ rustPlatform.buildRustPackage rec {
       wasm-pack
       httplz
     ]
-    ++ lib.optionals stdenv.isDarwin [
+    ++ lib.optionals stdenv.buildPlatform.isDarwin [
       python3
     ];
 
