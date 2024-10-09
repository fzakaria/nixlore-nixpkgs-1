From: "Tali Auster" <me@tali.network>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] alire: 2.0.1 -> 2.0.2
Date: Wed, 09 Oct 2024 19:35:25 +0000
Message-ID: <347582.patch.ec6f7710bf4c@nixpkgs.nixlore.dev>
In-Reply-To: <347582@nixpkgs.nixlore.dev>
References: <347582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347582/commits/ec6f7710bf4cddfc6d832665a88f1ab40929cf37
X-GitHub-Login: atalii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/build-managers/alire/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/build-managers/alire/default.nix b/pkgs/development/tools/build-managers/alire/default.nix
index cfa6e58ff3a0..17f6f256edb3 100644
--- a/pkgs/development/tools/build-managers/alire/default.nix
+++ b/pkgs/development/tools/build-managers/alire/default.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "alire";
-  version = "2.0.1";
+  version = "2.0.2";
 
   src = fetchFromGitHub {
     owner = "alire-project";
     repo = "alire";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-fJXt3mM/v87hWumML6L3MH1O/uKkzmpE58B9nDRohzM=";
+    hash = "sha256-m4EPiqh7KCeNgq4G727jrW5ABb+uecvvpmZyskqtml4=";
 
     fetchSubmodules = true;
   };
@@ -21,7 +21,7 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [ gprbuild gnat ];
 
   postPatch = ''
-    patchShebangs ./dev/build.sh
+    patchShebangs ./dev/build.sh ./scripts/version-patcher.sh
   '';
 
   buildPhase = ''
