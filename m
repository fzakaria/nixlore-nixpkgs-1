From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] waybar: 0.10.4 -> 0.11.0
Date: Mon, 16 Sep 2024 02:45:36 +0000
Message-ID: <342195.patch.74988f014eec@nixpkgs.nixlore.dev>
In-Reply-To: <342195@nixpkgs.nixlore.dev>
References: <342195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342195/commits/74988f014eecd9fc95df92277f818f4a3a4e0a76
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/waybar/package.nix | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wa/waybar/package.nix b/pkgs/by-name/wa/waybar/package.nix
index c92d04e5a982..d234bcc0a40c 100644
--- a/pkgs/by-name/wa/waybar/package.nix
+++ b/pkgs/by-name/wa/waybar/package.nix
@@ -68,6 +68,7 @@
   nix-update-script,
   testers,
   waybar,
+  fetchpatch,
 }:
 
 let
@@ -81,13 +82,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "waybar";
-  version = "0.10.4";
+  version = "0.11.0";
 
   src = fetchFromGitHub {
     owner = "Alexays";
     repo = "Waybar";
     rev = finalAttrs.version;
-    hash = "sha256-/JW3WnRLpfz8j+9Zc9YkK63i8DjHrKwv9PWKIMz3MVI=";
+    hash = "sha256-3lc0voMU5RS+mEtxKuRayq/uJO09X7byq6Rm5NZohq8=";
   };
 
   postUnpack = lib.optional cavaSupport ''
@@ -97,6 +98,14 @@ stdenv.mkDerivation (finalAttrs: {
     popd
   '';
 
+  patches = [
+    # NOTE: Fixes an upstream bug from 0.11.0 release. Remove with next version
+    (fetchpatch {
+      url = "https://github.com/Alexays/Waybar/commit/0d02f6877d88551ea2be0cd151c1e6354e208b1c.patch";
+      hash = "sha256-wpdK6AY+14jt85dOQy6xkh8tNGDN2F9GA9zOfAuOaIc=";
+    })
+  ];
+
   nativeBuildInputs = [
     meson
     ninja
