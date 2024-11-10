From: "Theodore Ni" <3806110+tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] neovide: add missing cctools.libtool dependency
Date: Sun, 10 Nov 2024 04:24:05 +0000
Message-ID: <354914.patch.6e1f5c99af73@nixpkgs.nixlore.dev>
In-Reply-To: <354914@nixpkgs.nixlore.dev>
References: <354914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354914/commits/6e1f5c99af739a2017ff8145c7e905f49374d29f
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/neovide/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ne/neovide/package.nix b/pkgs/by-name/ne/neovide/package.nix
index dc49789cf5df..e6e3c242154c 100644
--- a/pkgs/by-name/ne/neovide/package.nix
+++ b/pkgs/by-name/ne/neovide/package.nix
@@ -12,6 +12,7 @@
 , pkg-config
 , python3
 , removeReferencesTo
+, cctools
 , xcbuild
 , SDL2
 , fontconfig
@@ -62,6 +63,7 @@ rustPlatform.buildRustPackage.override { stdenv = clangStdenv; } rec {
   SKIA_NINJA_COMMAND = "${ninja}/bin/ninja";
 
   nativeBuildInputs = [
+    cctools.libtool
     makeWrapper
     pkg-config
     python3 # skia
