From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/19] kdePackages: use ninja to speed things a little up
Date: Wed, 22 Jan 2025 00:20:10 +0000
Message-ID: <375685.patch.1a518cefd59a@nixpkgs.nixlore.dev>
In-Reply-To: <375685@nixpkgs.nixlore.dev>
References: <375685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375685/commits/1a518cefd59aa94f628f19d1af9761a88bb2d407
X-GitHub-Login: nelzblooket
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/lib/mk-kde-derivation.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/kde/lib/mk-kde-derivation.nix b/pkgs/kde/lib/mk-kde-derivation.nix
index e1a734211cdb..510d6f19a722 100644
--- a/pkgs/kde/lib/mk-kde-derivation.nix
+++ b/pkgs/kde/lib/mk-kde-derivation.nix
@@ -3,8 +3,8 @@ self:
   lib,
   stdenv,
   makeSetupHook,
-  fetchurl,
   cmake,
+  ninja,
   qt6,
 }:
 let
@@ -121,6 +121,7 @@ let
 
     nativeBuildInputs = [
       cmake
+      ninja
       qt6.wrapQtAppsHook
       moveDevHook
     ] ++ extraNativeBuildInputs;
