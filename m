From: "Olivier LDff" <olivier.ldff@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] rerun: add nasm feature
Date: Mon, 13 Jan 2025 14:17:38 +0000
Message-ID: <373461.patch.da83b17f8bbb@nixpkgs.nixlore.dev>
In-Reply-To: <373461@nixpkgs.nixlore.dev>
References: <373461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373461/commits/da83b17f8bbb9ad80056ba3fca0e266d8682cf0f
X-GitHub-Login: OlivierLDff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/rerun/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/re/rerun/package.nix b/pkgs/by-name/re/rerun/package.nix
index 7d44bbbdc4aa..3fb91c67988f 100644
--- a/pkgs/by-name/re/rerun/package.nix
+++ b/pkgs/by-name/re/rerun/package.nix
@@ -9,6 +9,7 @@
   pkg-config,
   protobuf,
   rustfmt,
+  nasm,
   # buildInputs
   freetype,
   glib,
@@ -48,6 +49,7 @@ rustPlatform.buildRustPackage rec {
   buildFeatures = [
     "native_viewer"
     "web_viewer"
+    "nasm"
   ];
 
   # When web_viewer is compiled, the wasm webviewer first needs to be built
@@ -77,6 +79,7 @@ rustPlatform.buildRustPackage rec {
     pkg-config
     protobuf
     rustfmt
+    nasm
   ];
 
   buildInputs = [
