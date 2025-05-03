From: "Heitor Augusto" <IAm.HeitorALN@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] rojo: use `finalAttrs` instead of `rec`
Date: Sat, 03 May 2025 15:41:23 +0000
Message-ID: <403942.patch.5a3ea8c347ff@nixpkgs.nixlore.dev>
In-Reply-To: <403942@nixpkgs.nixlore.dev>
References: <403942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403942/commits/5a3ea8c347ffb86a6cd527d7591b76377701ecb0
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ro/rojo/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ro/rojo/package.nix b/pkgs/by-name/ro/rojo/package.nix
index 40c6bfc99a78..e06c6648ffa9 100644
--- a/pkgs/by-name/ro/rojo/package.nix
+++ b/pkgs/by-name/ro/rojo/package.nix
@@ -6,14 +6,14 @@
   pkg-config,
   openssl,
 }:
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rojo";
   version = "7.5.0";
 
   src = fetchFromGitHub {
     owner = "rojo-rbx";
     repo = "rojo";
-    rev = "v${version}";
+    rev = "v${finalAttrs.version}";
     hash = "sha256-aCwQ07z7MhBS4C03npwjQOmfJXwD7trYo/upT3GAkHU=";
     fetchSubmodules = true;
   };
@@ -31,9 +31,9 @@ rustPlatform.buildRustPackage rec {
   doCheck = !stdenv.hostPlatform.isDarwin;
 
   meta = {
-    changelog = "https://github.com/rojo-rbx/rojo/blob/v${version}/CHANGELOG.md";
+    changelog = "https://github.com/rojo-rbx/rojo/blob/v${finalAttrs.version}/CHANGELOG.md";
     description = "Project management tool for Roblox";
-    downloadPage = "https://github.com/rojo-rbx/rojo/releases/tag/v${version}";
+    downloadPage = "https://github.com/rojo-rbx/rojo/releases/tag/v${finalAttrs.version}";
     homepage = "https://rojo.space";
     license = lib.licenses.mpl20;
     longDescription = ''
@@ -42,4 +42,4 @@ rustPlatform.buildRustPackage rec {
     mainProgram = "rojo";
     maintainers = with lib.maintainers; [ wackbyte ];
   };
-}
+})
