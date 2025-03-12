From: "Stefano De Vuono" <io@stefanodevuono.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xeus-zmq: 1.3.0 -> 3.1.0 (#389393)
Date: Wed, 12 Mar 2025 23:47:17 +0000
Message-ID: <389393.patch.eb3dfef93cc1@nixpkgs.nixlore.dev>
In-Reply-To: <389393@nixpkgs.nixlore.dev>
References: <389393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389393/commits/eb3dfef93cc10f89c6d7f2df1b5f649adaca4013
X-GitHub-Login: StefanoDeVuono
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

separate packages for v3 and v1

add xeus-zmq-1.3.0 overrride; rm xeus-zmq-1x pkg
---
 .../jupyter-kernels/xeus-cling/xeus-cling.nix     | 14 +++++++++++++-
 pkgs/by-name/xe/xeus-zmq/package.nix              | 15 +++++++++------
 2 files changed, 22 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/editors/jupyter-kernels/xeus-cling/xeus-cling.nix b/pkgs/applications/editors/jupyter-kernels/xeus-cling/xeus-cling.nix
index af0c5cce88f3..eb8da802af30 100644
--- a/pkgs/applications/editors/jupyter-kernels/xeus-cling/xeus-cling.nix
+++ b/pkgs/applications/editors/jupyter-kernels/xeus-cling/xeus-cling.nix
@@ -49,6 +49,18 @@ let
     buildInputs = oldAttrs.buildInputs ++ lib.singleton xtl;
   });
 
+  # Nixpkgs moved to xeus-zmq 3.x, but we need 1.x
+  xeus-zmq_1x = xeus-zmq.overrideAttrs (oldAttrs: {
+    version = "1.3.0";
+
+    src = fetchFromGitHub {
+      owner = "jupyter-xeus";
+      repo = "xeus-zmq";
+      tag = "1.3.0";
+      sha256 = "sha256-CrFb0LDb6akCfFnwMSa4H3D3A8KJx9Kiejw6VeV3IDs=";
+    };
+  });
+
 in
 
 clangStdenv.mkDerivation rec {
@@ -78,7 +90,7 @@ clangStdenv.mkDerivation rec {
     openssl
     pugixml
     xeus_3_2_0
-    xeus-zmq
+    xeus-zmq_1x
     xtl
     zeromq
     zlib
diff --git a/pkgs/by-name/xe/xeus-zmq/package.nix b/pkgs/by-name/xe/xeus-zmq/package.nix
index ae4374163458..4162f434eef2 100644
--- a/pkgs/by-name/xe/xeus-zmq/package.nix
+++ b/pkgs/by-name/xe/xeus-zmq/package.nix
@@ -5,6 +5,7 @@
   cmake,
   cppzmq,
   libuuid,
+  nix-update-script,
   nlohmann_json,
   openssl,
   xeus,
@@ -12,15 +13,15 @@
   zeromq,
 }:
 
-clangStdenv.mkDerivation rec {
+clangStdenv.mkDerivation (finalAttrs: {
   pname = "xeus-zmq";
-  version = "1.3.0";
+  version = "3.1.0";
 
   src = fetchFromGitHub {
     owner = "jupyter-xeus";
-    repo = "xeus-zmq";
-    rev = "${version}";
-    hash = "sha256-CrFb0LDb6akCfFnwMSa4H3D3A8KJx9Kiejw6VeV3IDs=";
+    repo = finalAttrs.pname;
+    tag = finalAttrs.version;
+    hash = "sha256-ODjgOSQfHb9HWhdiWa0seDx0ElhrhhJRj2RfiMaUQGU=";
   };
 
   nativeBuildInputs = [ cmake ];
@@ -36,6 +37,8 @@ clangStdenv.mkDerivation rec {
 
   propagatedBuildInputs = [ nlohmann_json ];
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "ZeroMQ-based middleware for xeus";
     homepage = "https://github.com/jupyter-xeus/xeus-zmq";
@@ -43,4 +46,4 @@ clangStdenv.mkDerivation rec {
     maintainers = with lib.maintainers; [ thomasjm ];
     platforms = lib.platforms.all;
   };
-}
+})
