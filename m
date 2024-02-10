From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] lightning: 2.2.2 -> 2.2.3
Date: Sat, 10 Feb 2024 13:13:08 +0000
Message-ID: <287768.patch.40cdf4d54c27@nixpkgs.nixlore.dev>
In-Reply-To: <287768@nixpkgs.nixlore.dev>
References: <287768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287768/commits/40cdf4d54c27a0918ec3ded15112bebebd080431
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Enable disassembler
---
 pkgs/by-name/li/lightning/package.nix | 18 +++++++++++++++---
 1 file changed, 15 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/lightning/package.nix b/pkgs/by-name/li/lightning/package.nix
index bd837166fd89..b9414fb61346 100644
--- a/pkgs/by-name/li/lightning/package.nix
+++ b/pkgs/by-name/li/lightning/package.nix
@@ -1,24 +1,36 @@
 { lib
 , fetchurl
 , libopcodes
+, libiberty
 , stdenv
+, libbfd
+, zlib
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "lightning";
-  version = "2.2.2";
+  version = "2.2.3";
 
   src = fetchurl {
     url = "mirror://gnu/lightning/lightning-${finalAttrs.version}.tar.gz";
-    hash = "sha256-CsqCQt6tF9YhF7z8sHjmqeqFbMgXQoE8noOUvM5zs+I=";
+    hash = "sha256-wEXHozoAr/v+sRBm+lAsA5kuR0piupWXeq0G28FMaCk=";
   };
 
   outputs = [ "out" "dev" "info" ];
 
-  nativeCheckInputs = [ libopcodes ];
+  buildInputs = [
+    libopcodes
+    libbfd
+    libiberty
+    zlib
+  ];
 
   strictDeps = true;
 
+  configureFlags = [
+    (lib.enableFeature true "disassembler")
+  ];
+
   doCheck = true;
 
   meta = {
