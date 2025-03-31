From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_omake:_0.10.6_=E2=86=92_0.10.7?=
Date: Mon, 31 Mar 2025 05:08:37 +0000
Message-ID: <394800.patch.a83347b14b0b@nixpkgs.nixlore.dev>
In-Reply-To: <394800@nixpkgs.nixlore.dev>
References: <394800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394800/commits/a83347b14b0bc885d945cb979f5bae6222ed5aa0
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/om/omake/package.nix | 17 +++++++++--------
 1 file changed, 9 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/om/omake/package.nix b/pkgs/by-name/om/omake/package.nix
index 2cb994682e72..b570810c45a7 100644
--- a/pkgs/by-name/om/omake/package.nix
+++ b/pkgs/by-name/om/omake/package.nix
@@ -1,18 +1,19 @@
 {
   lib,
   stdenv,
-  fetchurl,
+  fetchFromGitHub,
   ocaml,
 }:
 
-stdenv.mkDerivation rec {
-
+stdenv.mkDerivation (finalAttrs: {
   pname = "omake";
-  version = "0.10.6";
+  version = "0.10.7";
 
-  src = fetchurl {
-    url = "http://download.camlcity.org/download/${pname}-${version}.tar.gz";
-    hash = "sha256-AuSZEnybyk8HaDZ7mbwDqjFXMXVQ7TDRuRU/aRY8/yE=";
+  src = fetchFromGitHub {
+    owner = "ocaml-omake";
+    repo = "omake";
+    tag = "omake-${finalAttrs.version}";
+    hash = "sha256-5ZOdY3uGcI0KGpnr7epUwe2ueKCoLeaHGzaiTiXLNoc=";
   };
 
   strictDeps = true;
@@ -28,4 +29,4 @@ stdenv.mkDerivation rec {
     ];
     inherit (ocaml.meta) platforms;
   };
-}
+})
