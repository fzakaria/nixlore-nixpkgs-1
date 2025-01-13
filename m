From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pocl: fix update script
Date: Mon, 13 Jan 2025 19:53:51 +0000
Message-ID: <373537.patch.2ab0a2bfd2f1@nixpkgs.nixlore.dev>
In-Reply-To: <373537@nixpkgs.nixlore.dev>
References: <373537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373537/commits/2ab0a2bfd2f17f8cc0573836da4bcf22e12861f8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/pocl/package.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/po/pocl/package.nix b/pkgs/by-name/po/pocl/package.nix
index 4f1d93a72eb8..026cb18b7f7a 100644
--- a/pkgs/by-name/po/pocl/package.nix
+++ b/pkgs/by-name/po/pocl/package.nix
@@ -2,7 +2,8 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  nix-update-script,
+  unstableGitUpdater,
+  writeShellScript,
   cmake,
   pkg-config,
   hwloc,
@@ -76,7 +77,11 @@ stdenv.mkDerivation (finalAttrs: {
     spirv-llvm-translator
   ];
 
-  passthru.updateScript = nix-update-script { };
+  passthru.updateScript = unstableGitUpdater {
+    tagConverter = writeShellScript "tag-converter" ''
+      sed -e 's/^v//g' -e 's/-RC.*//g'
+    '';
+  };
 
   meta = {
     description = "A portable open source (MIT-licensed) implementation of the OpenCL standard";
