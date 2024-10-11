From: "Tali Auster" <me@tali.network>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] alire: 2.0.1 -> 2.0.2
Date: Fri, 11 Oct 2024 23:21:35 +0000
Message-ID: <348016.patch.943743dadd71@nixpkgs.nixlore.dev>
In-Reply-To: <348016@nixpkgs.nixlore.dev>
References: <348016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348016/commits/943743dadd713562b3c22552b66d9d553cb26676
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ec6f7710bf4cddfc6d832665a88f1ab40929cf37)
---
 pkgs/development/tools/build-managers/alire/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/build-managers/alire/default.nix b/pkgs/development/tools/build-managers/alire/default.nix
index b7613fe6e045..36851de94471 100644
--- a/pkgs/development/tools/build-managers/alire/default.nix
+++ b/pkgs/development/tools/build-managers/alire/default.nix
@@ -8,13 +8,13 @@
 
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
@@ -22,7 +22,7 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [ gprbuild gnat ];
 
   postPatch = ''
-    patchShebangs ./dev/build.sh
+    patchShebangs ./dev/build.sh ./scripts/version-patcher.sh
   '';
 
   buildPhase = ''
