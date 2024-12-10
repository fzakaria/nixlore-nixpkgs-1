From: "NotAShelf" <raf@notashelf.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] equicord: add `passthru.updateScript`
Date: Tue, 10 Dec 2024 23:44:17 +0000
Message-ID: <364064.patch.930c4ea2d7a9@nixpkgs.nixlore.dev>
In-Reply-To: <364064@nixpkgs.nixlore.dev>
References: <364064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364064/commits/930c4ea2d7a9fce9fff266692befabd515ea4069
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/eq/equicord/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/eq/equicord/package.nix b/pkgs/by-name/eq/equicord/package.nix
index 9e8ee5928f0d..f66050898c7a 100644
--- a/pkgs/by-name/eq/equicord/package.nix
+++ b/pkgs/by-name/eq/equicord/package.nix
@@ -5,6 +5,7 @@
   nodejs,
   pnpm_9,
   stdenv,
+  nix-update-script,
   buildWebExtension ? false,
 }:
 stdenv.mkDerivation (finalAttrs: {
@@ -51,6 +52,8 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "The other cutest Discord client mod";
     homepage = "https://github.com/Equicord/Equicord";
