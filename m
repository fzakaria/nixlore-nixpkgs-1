From: "Tomo" <tomodachi94@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] exodus: use requireFile for src
Date: Mon, 28 Oct 2024 07:22:43 +0000
Message-ID: <351824.patch.c0738f3d8797@nixpkgs.nixlore.dev>
In-Reply-To: <351824@nixpkgs.nixlore.dev>
References: <351824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351824/commits/c0738f3d8797c5c625b213ceb7c053d581d08c76
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream blocks automated downloads based on User-Agent:
https://github.com/NixOS/nixpkgs/issues/313548#issuecomment-2131323093

Closes #313548
---
 pkgs/by-name/ex/exodus/package.nix | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ex/exodus/package.nix b/pkgs/by-name/ex/exodus/package.nix
index a2a46d081f9e..b301e4e26cd8 100644
--- a/pkgs/by-name/ex/exodus/package.nix
+++ b/pkgs/by-name/ex/exodus/package.nix
@@ -1,7 +1,7 @@
 {
   stdenv,
   lib,
-  fetchurl,
+  requireFile,
   unzip,
   glib,
   systemd,
@@ -30,13 +30,9 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "exodus";
   version = "24.19.4";
 
-  src = fetchurl {
+  src = requireFile {
     name = "exodus-linux-x64-${finalAttrs.version}.zip";
     url = "https://downloads.exodus.com/releases/exodus-linux-x64-${finalAttrs.version}.zip";
-    curlOptsList = [
-      "--user-agent"
-      "Mozilla/5.0"
-    ];
     hash = "sha256-+g7DdDrSVmBl1wCSCoJcO2gmbWQBnJUYqjT+GuDlCYw=";
   };
 
