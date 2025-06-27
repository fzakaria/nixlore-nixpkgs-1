From: "Not Existing" <61290107+N0tExisting@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] binaryninja-free: Fix libxml2 breakage
Date: Fri, 27 Jun 2025 10:08:45 +0000
Message-ID: <420487.patch.412bbf941213@nixpkgs.nixlore.dev>
In-Reply-To: <420487@nixpkgs.nixlore.dev>
References: <420487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420487/commits/412bbf941213f68188ea8b59a7c8ef7611e35b4d
X-GitHub-Login: N0tExisting
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #418655

See: #396195
---
 pkgs/by-name/bi/binaryninja-free/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/bi/binaryninja-free/package.nix b/pkgs/by-name/bi/binaryninja-free/package.nix
index e243827744d5..08826afa917a 100644
--- a/pkgs/by-name/bi/binaryninja-free/package.nix
+++ b/pkgs/by-name/bi/binaryninja-free/package.nix
@@ -16,6 +16,7 @@
   xcbutilkeysyms,
   xcbutilrenderutil,
   xcbutilwm,
+  libxml2,
 }:
 stdenv.mkDerivation rec {
   pname = "binaryninja-free";
@@ -66,6 +67,12 @@ stdenv.mkDerivation rec {
     xcbutilwm
   ];
 
+  preFixup = ''
+    # Fix libxml2 breakage. See https://github.com/NixOS/nixpkgs/pull/396195#issuecomment-2881757108
+    mkdir -p "$out/lib"
+    ln -s "${lib.getLib libxml2}/lib/libxml2.so" "$out/lib/libxml2.so.2"
+  '';
+
   installPhase = ''
     runHook preInstall
     mkdir -p $out/
