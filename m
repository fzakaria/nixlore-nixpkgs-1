From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] misskey: add updateScript
Date: Mon, 07 Jul 2025 09:29:36 +0000
Message-ID: <423156.patch.34aecb9cc297@nixpkgs.nixlore.dev>
In-Reply-To: <423156@nixpkgs.nixlore.dev>
References: <423156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423156/commits/34aecb9cc297f110231259673bbe19e83b900b36
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/misskey/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/mi/misskey/package.nix b/pkgs/by-name/mi/misskey/package.nix
index 6fe2fe4d4be5..260f667de774 100644
--- a/pkgs/by-name/mi/misskey/package.nix
+++ b/pkgs/by-name/mi/misskey/package.nix
@@ -13,7 +13,7 @@
   ffmpeg-headless,
   writeShellScript,
   xcbuild,
-  ...
+  nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -123,6 +123,7 @@ stdenv.mkDerivation (finalAttrs: {
   passthru = {
     inherit (finalAttrs) pnpmDeps;
     tests.misskey = nixosTests.misskey;
+    updateScript = nix-update-script { };
   };
 
   meta = {
