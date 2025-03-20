From: "Mikael Voss" <mvs@nyantec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] gd: provide update script
Date: Thu, 20 Mar 2025 09:38:33 +0000
Message-ID: <391525.patch.3bfb9cb0b582@nixpkgs.nixlore.dev>
In-Reply-To: <391525@nixpkgs.nixlore.dev>
References: <391525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391525/commits/3bfb9cb0b5825c294a7ab0793253bc6ae7f4b69a
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gd/gd/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/gd/gd/package.nix b/pkgs/by-name/gd/gd/package.nix
index 6bf6d4f276a9..0ed283e65f4d 100644
--- a/pkgs/by-name/gd/gd/package.nix
+++ b/pkgs/by-name/gd/gd/package.nix
@@ -15,6 +15,7 @@
   libavif,
   fontconfig,
   freetype,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -70,6 +71,13 @@ stdenv.mkDerivation (finalAttrs: {
 
   doCheck = true;
 
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version-regex"
+      "gd-(.*)"
+    ];
+  };
+
   meta = {
     homepage = "https://libgd.github.io/";
     description = "Dynamic image creation library";
