From: "lucasew" <lucas59356@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] darktable: fix updateScript
Date: Tue, 24 Dec 2024 15:46:30 +0000
Message-ID: <367947.patch.40aa0e85b2e3@nixpkgs.nixlore.dev>
In-Reply-To: <367947@nixpkgs.nixlore.dev>
References: <367947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367947/commits/40aa0e85b2e3452197c7ffc2d51fc62fac256816
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: lucasew <lucas59356@gmail.com>
---
 pkgs/by-name/da/darktable/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/da/darktable/package.nix b/pkgs/by-name/da/darktable/package.nix
index 8545d57c91ea..41c63a54bc4f 100644
--- a/pkgs/by-name/da/darktable/package.nix
+++ b/pkgs/by-name/da/darktable/package.nix
@@ -62,7 +62,7 @@
   gtk-mac-integration,
 
   versionCheckHook,
-  nix-update-script,
+  gitUpdater,
 }:
 
 stdenv.mkDerivation rec {
@@ -171,8 +171,9 @@ stdenv.mkDerivation rec {
   versionCheckProgramArg = [ "--version" ];
   doInstallCheck = true;
 
-  passthru.updateScript = nix-update-script {
+  passthru.updateScript = gitUpdater {
     rev-prefix = "release-";
+    url = "https://github.com/darktable-org/darktable";
   };
 
   meta = {
