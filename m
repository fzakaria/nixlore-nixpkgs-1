From: "Nia" <46850780+nyakase@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] raycast: 2.10.1.0 -> 2.16.2.0
Date: Fri, 11 Dec 2026 07:29:35 +0000
Message-ID: <600650.patch.a2dbdabdd0a2@nixpkgs.nixlore.dev>
In-Reply-To: <600650@nixpkgs.nixlore.dev>
References: <600650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600650/commits/a2dbdabdd0a234361d909c7253d8b58ad49ad302
X-GitHub-Login: nyakase
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/raycast/package.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ra/raycast/package.nix b/pkgs/by-name/ra/raycast/package.nix
index 781d4d65215e..e01f208e02e6 100644
--- a/pkgs/by-name/ra/raycast/package.nix
+++ b/pkgs/by-name/ra/raycast/package.nix
@@ -6,20 +6,20 @@
   cacert,
   curl,
   openssl,
-  undmg,
+  _7zz,
 }:
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "raycast";
-  version = "2.10.1.0";
+  version = "2.16.2.0";
 
   __structuredAttrs = true;
   strictDeps = true;
 
   src = fetchurl {
     name = "Raycast.dmg";
-    url = "https://x-r2.raycast-releases.com/Raycast_2.10.1.0_563d899ebb_arm64.dmg";
-    hash = "sha256-tjTPKzF/FmcreBZzSV3XkLKVMAlRKd9Qkbumw8e9u/0=";
+    url = "https://x-r2.raycast-releases.com/Raycast_2.16.2.0_b0cd0e289c_arm64.dmg";
+    hash = "sha256-cI/bn/9Aj51puzta+9HPc3i195uplwHoZDKMVSC07kg=";
   };
 
   dontPatch = true;
@@ -27,7 +27,8 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   dontBuild = true;
   dontFixup = true;
 
-  nativeBuildInputs = [ undmg ];
+  # dmg is APFS formatted, which is unsupported by undmg.
+  nativeBuildInputs = [ _7zz ];
 
   sourceRoot = "Raycast.app";
 
