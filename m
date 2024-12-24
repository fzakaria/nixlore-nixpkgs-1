From: "lucasew" <lucas59356@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] darktable: fix updateScript, use fetchFromGitHub
Date: Tue, 24 Dec 2024 02:26:03 +0000
Message-ID: <367780.patch.7b27044975d8@nixpkgs.nixlore.dev>
In-Reply-To: <367780@nixpkgs.nixlore.dev>
References: <367780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367780/commits/7b27044975d809f2be6ba79ea1ade8687313c638
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: lucasew <lucas59356@gmail.com>
---
 pkgs/by-name/da/darktable/package.nix | 17 +++++++++--------
 1 file changed, 9 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/da/darktable/package.nix b/pkgs/by-name/da/darktable/package.nix
index 8545d57c91ea..aecf0fd12ec2 100644
--- a/pkgs/by-name/da/darktable/package.nix
+++ b/pkgs/by-name/da/darktable/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  fetchurl,
+  fetchFromGitHub,
 
   # nativeBuildInputs
   cmake,
@@ -62,16 +62,19 @@
   gtk-mac-integration,
 
   versionCheckHook,
-  nix-update-script,
+  gitUpdater,
 }:
 
 stdenv.mkDerivation rec {
   version = "5.0.0";
   pname = "darktable";
 
-  src = fetchurl {
-    url = "https://github.com/darktable-org/darktable/releases/download/release-${version}/darktable-${version}.tar.xz";
-    hash = "sha256-6qE25uYku1MScoLiaq+gRBq8wYm1U3FGXh9aikk/o6E=";
+  src = fetchFromGitHub {
+    owner = "darktable-org";
+    repo = "darktable";
+    tag = "release-${version}";
+    fetchSubmodules = true;
+    hash = "sha256-PjNqZDFrdYzXSiZ9kTLtZSq+vFuqbFQzduDVMrFtzE0=";
   };
 
   nativeBuildInputs = [
@@ -171,9 +174,7 @@ stdenv.mkDerivation rec {
   versionCheckProgramArg = [ "--version" ];
   doInstallCheck = true;
 
-  passthru.updateScript = nix-update-script {
-    rev-prefix = "release-";
-  };
+  passthru.updateScript = gitUpdater { rev-prefix = "release-"; };
 
   meta = {
     description = "Virtual lighttable and darkroom for photographers";
