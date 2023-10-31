From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 046/100] vulkan-tools: 1.3.261 -> 1.3.268
Date: Tue, 31 Oct 2023 20:09:46 +0000
Message-ID: <264657.patch.f7d602d8af8d@nixpkgs.nixlore.dev>
In-Reply-To: <264657@nixpkgs.nixlore.dev>
References: <264657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264657/commits/f7d602d8af8d0db90c57fb47e0b7b04546e919b9
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/graphics/vulkan-tools/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/graphics/vulkan-tools/default.nix b/pkgs/tools/graphics/vulkan-tools/default.nix
index 9327bd9c9d6e..1f5ec9231a8e 100644
--- a/pkgs/tools/graphics/vulkan-tools/default.nix
+++ b/pkgs/tools/graphics/vulkan-tools/default.nix
@@ -22,13 +22,13 @@
 
 stdenv.mkDerivation rec {
   pname = "vulkan-tools";
-  version = "1.3.261";
+  version = "1.3.268.0";
 
   src = fetchFromGitHub {
     owner = "KhronosGroup";
     repo = "Vulkan-Tools";
-    rev = "v${version}";
-    hash = "sha256-C5FVkI9F/dgIS8qp7VaOn9J2zoNLb1PnmgAemsVO6zM=";
+    rev = "vulkan-sdk-${version}";
+    hash = "sha256-IsMxiAR4ak6kC3BNYhtI+JVNkEka4ZceSElxk39THXg=";
   };
 
   nativeBuildInputs = [
@@ -59,7 +59,7 @@ stdenv.mkDerivation rec {
 
   libraryPath = lib.strings.makeLibraryPath [ vulkan-loader ];
 
-  patches = [
+  patches = lib.optionals stdenv.isDarwin [
     # Vulkan-Tools expects to find the MoltenVK ICD and `libMoltenVK.dylib` in its source repo.
     # Patch it to use the already-built binaries and ICD in nixpkgs.
     ./use-nix-moltenvk.patch
