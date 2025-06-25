From: "Tom van Dijk" <18gatenmaker6@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] vintagestory: enable versionCheckHook
Date: Wed, 25 Jun 2025 18:49:58 +0000
Message-ID: <420002.patch.f92f8e2ac354@nixpkgs.nixlore.dev>
In-Reply-To: <420002@nixpkgs.nixlore.dev>
References: <420002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420002/commits/f92f8e2ac3548208307d15d9ae9abd4582bb4584
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: ShamrockLee <shamrocklee@posteo.net>
---
 pkgs/by-name/vi/vintagestory/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/vi/vintagestory/package.nix b/pkgs/by-name/vi/vintagestory/package.nix
index b075b9b23dc2..f8a11503341a 100644
--- a/pkgs/by-name/vi/vintagestory/package.nix
+++ b/pkgs/by-name/vi/vintagestory/package.nix
@@ -5,6 +5,7 @@
   makeWrapper,
   makeDesktopItem,
   copyDesktopItems,
+  versionCheckHook,
   cairo,
   libGLU,
   libglvnd,
@@ -105,6 +106,9 @@ stdenv.mkDerivation (finalAttrs: {
      done
   '';
 
+  doInstallCheck = true;
+  installCheckInputs = [ versionCheckHook ];
+
   passthru = {
     updateScript = ./update.sh;
     runtimeLibs = [
