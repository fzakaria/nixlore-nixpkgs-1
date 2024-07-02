From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ladybird: enable wayland support
Date: Tue, 02 Jul 2024 15:40:51 +0000
Message-ID: <324080.patch.c08bbafd03af@nixpkgs.nixlore.dev>
In-Reply-To: <324080@nixpkgs.nixlore.dev>
References: <324080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324080/commits/c08bbafd03aff81ea99c1b9bf648ecd7fc095f37
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a63f279bb680db7cad226c191b0e6146f9e8491e)
---
 pkgs/applications/networking/browsers/ladybird/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/networking/browsers/ladybird/default.nix b/pkgs/applications/networking/browsers/ladybird/default.nix
index 50b10de71981..294d288a36cb 100644
--- a/pkgs/applications/networking/browsers/ladybird/default.nix
+++ b/pkgs/applications/networking/browsers/ladybird/default.nix
@@ -120,6 +120,8 @@ stdenv.mkDerivation (finalAttrs: {
     qtbase
     qtmultimedia
     woff2
+  ] ++ lib.optional stdenv.isLinux [
+    qtwayland
   ] ++ lib.optionals stdenv.isDarwin [
     AppKit
     Cocoa
