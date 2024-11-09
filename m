From: "Person1873" <87143469+Person1873@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/11] Update package.nix
Date: Sat, 09 Nov 2024 07:44:14 +0000
Message-ID: <354700.patch.959f7d2f3594@nixpkgs.nixlore.dev>
In-Reply-To: <354700@nixpkgs.nixlore.dev>
References: <354700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354700/commits/959f7d2f3594d665f27762dc897f9f78af9d6a48
X-GitHub-Login: Person1873
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

missing wayland-scanner build time dependency
---
 pkgs/by-name/dw/dwlmsg/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/dw/dwlmsg/package.nix b/pkgs/by-name/dw/dwlmsg/package.nix
index 3302432c85e3..6ea85e96d075 100644
--- a/pkgs/by-name/dw/dwlmsg/package.nix
+++ b/pkgs/by-name/dw/dwlmsg/package.nix
@@ -4,6 +4,7 @@
   pkg-config,
   stdenv,
   wayland,
+  wayland-scanner,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -24,6 +25,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     wayland
+    wayland-scanner
   ];
 
   outputs = [
