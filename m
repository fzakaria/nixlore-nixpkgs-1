From: "aucub" <78630225+aucub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] daed: add update script
Date: Wed, 15 Jan 2025 19:05:41 +0000
Message-ID: <374122.patch.d18c82bc1c6d@nixpkgs.nixlore.dev>
In-Reply-To: <374122@nixpkgs.nixlore.dev>
References: <374122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374122/commits/d18c82bc1c6d61f6b121ad24fccecfb855b89df9
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/daed/package.nix | 18 +++++++++++++++++-
 1 file changed, 17 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/da/daed/package.nix b/pkgs/by-name/da/daed/package.nix
index 3143b3c33a76..abb62cfaf989 100644
--- a/pkgs/by-name/da/daed/package.nix
+++ b/pkgs/by-name/da/daed/package.nix
@@ -6,6 +6,8 @@
   buildGoModule,
   fetchFromGitHub,
   lib,
+  _experimental-update-script-combinators,
+  nix-update-script,
 }:
 
 let
@@ -47,7 +49,12 @@ let
   };
 in
 buildGoModule rec {
-  inherit pname version src;
+  inherit
+    pname
+    version
+    src
+    web
+    ;
   sourceRoot = "${src.name}/wing";
 
   vendorHash = "sha256-TBR3MmpTdwIwyekU+nrHhzsN31E30+Rqd3FoBL3dl4U=";
@@ -81,6 +88,15 @@ buildGoModule rec {
     runHook postBuild
   '';
 
+  passthru.updateScript = _experimental-update-script-combinators.sequence [
+    (nix-update-script {
+      attrPath = "daed.web";
+    })
+    (nix-update-script {
+      extraArgs = [ "--version=skip" ];
+    })
+  ];
+
   meta = {
     description = "Modern dashboard with dae";
     homepage = "https://github.com/daeuniverse/daed";
