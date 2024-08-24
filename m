From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] mawk: add update script
Date: Sat, 24 Aug 2024 14:00:57 +0000
Message-ID: <337017.patch.bca63da59402@nixpkgs.nixlore.dev>
In-Reply-To: <337017@nixpkgs.nixlore.dev>
References: <337017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337017/commits/bca63da59402d10ba33ec8be14759f86cf6e5835
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mawk/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ma/mawk/package.nix b/pkgs/by-name/ma/mawk/package.nix
index f189ba5f035c..482d6940c7c8 100644
--- a/pkgs/by-name/ma/mawk/package.nix
+++ b/pkgs/by-name/ma/mawk/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   buildPackages,
+  directoryListingUpdater,
   fetchurl,
   stdenv,
   testers,
@@ -25,6 +26,10 @@ stdenv.mkDerivation (finalAttrs: {
       package = finalAttrs.finalPackage;
       command = "mawk -W version";
     };
+    updateScript = directoryListingUpdater {
+      inherit (finalAttrs) pname version;
+      url = "https://invisible-island.net/archives/mawk/";
+    };
   };
 
   meta = {
