From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kew: fix cross builds
Date: Thu, 01 May 2025 06:50:25 +0000
Message-ID: <403223.patch.8bbe4a3db81e@nixpkgs.nixlore.dev>
In-Reply-To: <403223@nixpkgs.nixlore.dev>
References: <403223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403223/commits/8bbe4a3db81e528b4d23e17258a6e848fcdb0c39
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ke/kew/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/by-name/ke/kew/package.nix b/pkgs/by-name/ke/kew/package.nix
index 5bcd51ad9ead..c7fb310dd0ea 100644
--- a/pkgs/by-name/ke/kew/package.nix
+++ b/pkgs/by-name/ke/kew/package.nix
@@ -26,6 +26,11 @@
   withPulseaudio ? config.pulseaudio or stdenv.hostPlatform.isLinux,
 }:
 
+let
+  uppercaseFirst =
+    x: (lib.toUpper (lib.substring 0 1 x)) + (lib.substring 1 ((lib.strings.stringLength x) - 1) x);
+in
+
 stdenv.mkDerivation (finalAttrs: {
   pname = "kew";
   version = "3.2.0";
@@ -37,6 +42,12 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-nntbxDy1gfd4F/FvlilLeOAepqtxhnYE2XRjJSlFvgI=";
   };
 
+  postPatch = ''
+    substituteInPlace Makefile \
+      --replace-fail '$(shell uname -s)' '${uppercaseFirst stdenv.hostPlatform.parsed.kernel.name}' \
+      --replace-fail '$(shell uname -m)' '${stdenv.hostPlatform.parsed.cpu.name}'
+  '';
+
   nativeBuildInputs =
     [
       pkg-config
