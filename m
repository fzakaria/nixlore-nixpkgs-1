From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] neovide: fix eval on Linux
Date: Sat, 16 Nov 2024 08:31:49 +0000
Message-ID: <356401.patch.af84462b0496@nixpkgs.nixlore.dev>
In-Reply-To: <356401@nixpkgs.nixlore.dev>
References: <356401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356401/commits/af84462b049698a9f10243746c8d7a8085c02fcb
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/neovide/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ne/neovide/package.nix b/pkgs/by-name/ne/neovide/package.nix
index d23f77669caa..7010958c1372 100644
--- a/pkgs/by-name/ne/neovide/package.nix
+++ b/pkgs/by-name/ne/neovide/package.nix
@@ -62,11 +62,12 @@ rustPlatform.buildRustPackage.override { stdenv = clangStdenv; } rec {
   SKIA_NINJA_COMMAND = "${ninja}/bin/ninja";
 
   nativeBuildInputs = [
-    cctools.libtool
     makeWrapper
     pkg-config
     python3 # skia
     removeReferencesTo
+  ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    cctools.libtool
   ];
 
   nativeCheckInputs = [ neovim ];
