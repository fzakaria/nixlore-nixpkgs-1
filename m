From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mldonkey: fix the build with GCC 14
Date: Fri, 10 Jan 2025 19:55:45 +0000
Message-ID: <372734.patch.462b281abdfb@nixpkgs.nixlore.dev>
In-Reply-To: <372734@nixpkgs.nixlore.dev>
References: <372734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372734/commits/462b281abdfb1599de0d482ce22b72e39935c7db
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #372716
---
 .../networking/p2p/mldonkey/default.nix           | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/networking/p2p/mldonkey/default.nix b/pkgs/applications/networking/p2p/mldonkey/default.nix
index 1f144f9577e2..797618e57333 100644
--- a/pkgs/applications/networking/p2p/mldonkey/default.nix
+++ b/pkgs/applications/networking/p2p/mldonkey/default.nix
@@ -5,6 +5,7 @@
   fetchpatch,
   ocamlPackages,
   zlib,
+  wget,
 }:
 
 stdenv.mkDerivation rec {
@@ -40,12 +41,18 @@ stdenv.mkDerivation rec {
   '';
 
   strictDeps = true;
-  nativeBuildInputs = with ocamlPackages; [
-    ocaml
-    camlp4
-  ];
+  nativeBuildInputs =
+    (with ocamlPackages; [
+      ocaml
+      camlp4
+    ])
+    ++ [ wget ];
   buildInputs = (with ocamlPackages; [ num ]) ++ [ zlib ];
 
+  env = lib.optionalAttrs stdenv.cc.isGNU {
+    NIX_CFLAGS_COMPILE = "-Wno-error=incompatible-pointer-types";
+  };
+
   meta = {
     broken = stdenv.hostPlatform.isDarwin;
     description = "Client for many p2p networks, with multiple frontends";
