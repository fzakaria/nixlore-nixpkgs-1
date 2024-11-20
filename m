From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] u-config-unwrapped: add update script
Date: Wed, 20 Nov 2024 20:12:07 +0000
Message-ID: <357648.patch.b2c409cc3d6d@nixpkgs.nixlore.dev>
In-Reply-To: <357648@nixpkgs.nixlore.dev>
References: <357648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357648/commits/b2c409cc3d6df105b6b290bf010750e2c404e547
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/u-/u-config-unwrapped/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/u-/u-config-unwrapped/package.nix b/pkgs/by-name/u-/u-config-unwrapped/package.nix
index 6761db53b782..e4045f4bafaf 100644
--- a/pkgs/by-name/u-/u-config-unwrapped/package.nix
+++ b/pkgs/by-name/u-/u-config-unwrapped/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   installShellFiles,
   versionCheckHook,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -63,6 +64,8 @@ stdenv.mkDerivation (finalAttrs: {
   versionCheckProgram = "${placeholder "out"}/bin/${finalAttrs.meta.mainProgram}";
   doInstallCheck = true;
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Smaller, simpler, portable pkg-config clone";
     homepage = "https://github.com/skeeto/u-config";
