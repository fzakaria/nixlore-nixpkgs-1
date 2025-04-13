From: "rewine" <luhongxu@deepin.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] deepin.dtk6log: 0.0.1 -> 0.0.2
Date: Sun, 13 Apr 2025 07:37:50 +0000
Message-ID: <398294.patch.bac30ee1f8c4@nixpkgs.nixlore.dev>
In-Reply-To: <398294@nixpkgs.nixlore.dev>
References: <398294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398294/commits/bac30ee1f8c44a0a06a9b055854fba9059bee3b5
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/deepin/library/dtk6log/default.nix | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/pkgs/desktops/deepin/library/dtk6log/default.nix b/pkgs/desktops/deepin/library/dtk6log/default.nix
index ac47ad7a2be9..d29c8fb740ee 100644
--- a/pkgs/desktops/deepin/library/dtk6log/default.nix
+++ b/pkgs/desktops/deepin/library/dtk6log/default.nix
@@ -2,6 +2,7 @@
   stdenv,
   lib,
   fetchFromGitHub,
+  fetchpatch,
   cmake,
   pkg-config,
   qt6Packages,
@@ -12,15 +13,23 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "dtk6log";
-  version = "0.0.1";
+  version = "0.0.2";
 
   src = fetchFromGitHub {
     owner = "linuxdeepin";
     repo = "dtk6log";
     rev = finalAttrs.version;
-    hash = "sha256-R+jxlS8/FXUxnnzIDIePU2NwwNQU624n++E3q3oElco=";
+    hash = "sha256-uPuka+uVCcl2sBMr1SpgqLpcIqZm6BDZyGd7FOraHVM=";
   };
 
+  patches = [
+    (fetchpatch {
+      name = "resolve-compilation-issues-on-Qt-6_9.patch";
+      url = "https://github.com/linuxdeepin/dtklog/commit/ab7ed5aa8433c726470f2aecc1d99f118eae8b63.patch";
+      hash = "sha256-QK4MOAzTZjjK5qfmzguXAgHO9guMCRN/5y+llBSY2vk=";
+    })
+  ];
+
   nativeBuildInputs = [
     cmake
     pkg-config
