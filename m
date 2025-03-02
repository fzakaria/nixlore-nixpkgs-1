From: "Andrea Ciceri" <andrea.ciceri@autistici.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opencpn: use wrapGAppsHook3
Date: Sun, 02 Mar 2025 10:27:15 +0000
Message-ID: <386346.patch.71601a787446@nixpkgs.nixlore.dev>
In-Reply-To: <386346@nixpkgs.nixlore.dev>
References: <386346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386346/commits/71601a7874469b78e91f528890089c37b15738ac
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/opencpn/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/opencpn/default.nix b/pkgs/applications/misc/opencpn/default.nix
index cf253fa3bc52..2837666d49b1 100644
--- a/pkgs/applications/misc/opencpn/default.nix
+++ b/pkgs/applications/misc/opencpn/default.nix
@@ -12,7 +12,7 @@
   fetchFromGitHub,
   flac,
   gitMinimal,
-  gtk3,
+  wrapGAppsHook3,
   glew,
   gtest,
   jasper,
@@ -68,6 +68,7 @@ stdenv.mkDerivation (finalAttrs: {
       cmake
       pkg-config
       gtest
+      wrapGAppsHook3
     ]
     ++ lib.optionals stdenv.hostPlatform.isLinux [
       lsb-release
@@ -89,7 +90,6 @@ stdenv.mkDerivation (finalAttrs: {
       AppKit
     ]
     ++ [
-      gtk3
       glew
       jasper
       libGLU
