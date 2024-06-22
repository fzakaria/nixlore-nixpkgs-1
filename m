From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] prismlauncher: add updateScript
Date: Sat, 22 Jun 2024 23:04:42 +0000
Message-ID: <321851.patch.ea1cf5da523b@nixpkgs.nixlore.dev>
In-Reply-To: <321851@nixpkgs.nixlore.dev>
References: <321851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321851/commits/ea1cf5da523b1febfa5078a2c5db09fd056ffe92
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prismlauncher-unwrapped/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/pr/prismlauncher-unwrapped/package.nix b/pkgs/by-name/pr/prismlauncher-unwrapped/package.nix
index bc8b9b236d3c..c51d285068bf 100644
--- a/pkgs/by-name/pr/prismlauncher-unwrapped/package.nix
+++ b/pkgs/by-name/pr/prismlauncher-unwrapped/package.nix
@@ -11,6 +11,7 @@
   jdk17,
   kdePackages,
   ninja,
+  nix-update-script,
   stripJavaArchivesHook,
   tomlplusplus,
   zlib,
@@ -89,6 +90,10 @@ stdenv.mkDerivation (finalAttrs: {
 
   dontWrapQtApps = true;
 
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
   meta = {
     description = "Free, open source launcher for Minecraft";
     longDescription = ''
