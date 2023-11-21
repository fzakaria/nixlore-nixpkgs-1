From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/34] libxmlxx: Fix build with latest libxml2
Date: Tue, 21 Nov 2023 21:30:14 +0000
Message-ID: <269060.patch.e088a22ffd25@nixpkgs.nixlore.dev>
In-Reply-To: <269060@nixpkgs.nixlore.dev>
References: <269060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269060/commits/e088a22ffd257b8f280c63becbaf17c7b8d2fc09
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libxmlxx/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/libraries/libxmlxx/default.nix b/pkgs/development/libraries/libxmlxx/default.nix
index 3750479904c8..605668076d18 100644
--- a/pkgs/development/libraries/libxmlxx/default.nix
+++ b/pkgs/development/libraries/libxmlxx/default.nix
@@ -1,6 +1,7 @@
 { lib
 , stdenv
 , fetchurl
+, fetchpatch
 , pkg-config
 , libxml2
 , glibmm
@@ -20,6 +21,14 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-pDOYf1TMHsqoSvJq8EemLfnohFdODWhuXdxvcEQcFSs=";
   };
 
+  patches = [
+    # Fix compilation with libxml 2.12.
+    (fetchpatch {
+      url = "https://github.com/libxmlplusplus/libxmlplusplus/commit/1a5ec5cacf515bda4d655b2f20a65f4ca7e9b886.patch";
+      hash = "sha256-voGKykSjTUdNRNvMct0EI4ArANnyDXgyAgUM46sGbnk=";
+    })
+  ];
+
   nativeBuildInputs = [
     pkg-config
     meson
