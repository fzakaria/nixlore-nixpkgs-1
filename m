From: "Fernando Rodrigues" <alpha@sigmasquadron.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] xen: enable strictDeps
Date: Tue, 13 May 2025 02:07:56 +0000
Message-ID: <406638.patch.cb70f67e5b7b@nixpkgs.nixlore.dev>
In-Reply-To: <406638@nixpkgs.nixlore.dev>
References: <406638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406638/commits/cb70f67e5b7b2a9c68c03a45e1d67dad93ab74f5
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Shuffles the input lists to ensure Xen works with `strictDeps` enabled.
There are more derivations in `nativeBuildInputs` than strictly
necessary for a successful build, but Xen calls for the OCaml and dev86
binaries during certain situations when building certain components.

Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>
---
 pkgs/by-name/xe/xen/package.nix | 46 ++++++++++++++++++---------------
 1 file changed, 25 insertions(+), 21 deletions(-)

diff --git a/pkgs/by-name/xe/xen/package.nix b/pkgs/by-name/xe/xen/package.nix
index ff9e59346a5d..8e55937062b6 100644
--- a/pkgs/by-name/xe/xen/package.nix
+++ b/pkgs/by-name/xe/xen/package.nix
@@ -95,6 +95,7 @@ let
     inetutils
     iproute2
     iptables
+    libnl.bin
     multipath-tools
     nbd
     openvswitch
@@ -164,39 +165,42 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-v2DRJv+1bym8zAgU74lo1HQ/9rUcyK3qc4Eec4RpcEY=";
   };
 
-  nativeBuildInputs = [
-    autoPatchelfHook
-    bison
-    cmake
-    flex
-    pandoc
-    pkg-config
-    python3Packages.setuptools
-  ];
-  buildInputs =
+  strictDeps = true;
+
+  nativeBuildInputs =
     [
-      # Xen
       acpica-tools
-      bzip2
+      autoPatchelfHook
+      bison
+      cmake
       dev86
+      flex
+      pandoc
+      perl
+      pkg-config
+
+      # oxenstored
+      ocamlPackages.findlib
+      ocamlPackages.ocaml
+    ]
+    ++ (with python3Packages; [
+      python
+      setuptools
+      wrapPython
+    ]);
+
+  buildInputs =
+    [
+      bzip2
       e2fsprogs.dev
       libnl
       libuuid
       lzo
       ncurses
-      perl
-      python3Packages.python
       xz
       yajl
       zlib
       zstd
-
-      # oxenstored
-      ocamlPackages.findlib
-      ocamlPackages.ocaml
-
-      # Python Fixes
-      python3Packages.wrapPython
     ]
     ++ optionals withFlask [ checkpolicy ]
     ++ optionals (versionOlder finalAttrs.version "4.19") [ systemdMinimal ];
