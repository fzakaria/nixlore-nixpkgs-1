From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] hobbits: modernize
Date: Wed, 16 Apr 2025 19:48:34 +0000
Message-ID: <399305.patch.640b6763555a@nixpkgs.nixlore.dev>
In-Reply-To: <399305@nixpkgs.nixlore.dev>
References: <399305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399305/commits/640b6763555a1211a7775eedf4e2a2891f5d9c61
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/graphics/hobbits/default.nix | 20 ++++++++++----------
 1 file changed, 10 insertions(+), 10 deletions(-)

diff --git a/pkgs/tools/graphics/hobbits/default.nix b/pkgs/tools/graphics/hobbits/default.nix
index 8ffbf9a6084e..46b72e5b92d5 100644
--- a/pkgs/tools/graphics/hobbits/default.nix
+++ b/pkgs/tools/graphics/hobbits/default.nix
@@ -12,22 +12,22 @@
   wrapQtAppsHook,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "hobbits";
   version = "0.55.0";
 
   src = fetchFromGitHub {
     owner = "Mahlet-Inc";
     repo = "hobbits";
-    rev = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-W6QBLj+GkmM88cOVSIc1PLiVXysjv74J7citFW6SRDM=";
   };
 
   postPatch = ''
     substituteInPlace src/hobbits-core/settingsdata.cpp \
-      --replace "pythonHome = \"/usr\"" "pythonHome = \"${python3}\""
+      --replace-warn "pythonHome = \"/usr\"" "pythonHome = \"${python3}\""
     substituteInPlace cmake/gitversion.cmake \
-      --replace "[Mystery Build]" "${version}"
+      --replace-warn "[Mystery Build]" "${finalAttrs.version}"
   '';
 
   buildInputs = [
@@ -43,15 +43,15 @@ stdenv.mkDerivation rec {
     wrapQtAppsHook
   ];
 
-  cmakeFlags = [ "-DUSE_SYSTEM_PFFFT=ON" ];
+  cmakeFlags = [ (lib.cmakeBool "USE_SYSTEM_PFFFT" true) ];
 
   env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.hostPlatform.isAarch64 "-Wno-error=narrowing";
 
-  meta = with lib; {
+  meta = {
     description = "Multi-platform GUI for bit-based analysis, processing, and visualization";
     homepage = "https://github.com/Mahlet-Inc/hobbits";
-    license = licenses.mit;
-    maintainers = with maintainers; [ sikmir ];
-    platforms = platforms.linux;
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ sikmir ];
+    platforms = lib.platforms.linux;
   };
-}
+})
