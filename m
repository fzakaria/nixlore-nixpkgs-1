From: "bandithedoge" <bandithedoge@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nugget-doom: fix tag name in update script
Date: Tue, 08 Jul 2025 19:58:16 +0000
Message-ID: <423595.patch.9cf396a3dcfa@nixpkgs.nixlore.dev>
In-Reply-To: <423595@nixpkgs.nixlore.dev>
References: <423595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423595/commits/9cf396a3dcfacdde4d595546a782c76c5651e4f1
X-GitHub-Login: bandithedoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nu/nugget-doom/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/nu/nugget-doom/package.nix b/pkgs/by-name/nu/nugget-doom/package.nix
index b4fcc45a49b9..66301e825c5d 100644
--- a/pkgs/by-name/nu/nugget-doom/package.nix
+++ b/pkgs/by-name/nu/nugget-doom/package.nix
@@ -43,7 +43,12 @@ stdenv.mkDerivation (finalAttrs: {
     yyjson
   ];
 
-  passthru.updateScript = nix-update-script { };
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version-regex"
+      "nugget-doom-(.*)"
+    ];
+  };
 
   meta = {
     description = "Doom source port forked from Woof! with additional features";
