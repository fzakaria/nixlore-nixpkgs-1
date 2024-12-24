From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] darktable: fix updateScript eval
Date: Tue, 24 Dec 2024 16:03:55 +0000
Message-ID: <367950.patch.f537608a2bf8@nixpkgs.nixlore.dev>
In-Reply-To: <367950@nixpkgs.nixlore.dev>
References: <367950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367950/commits/f537608a2bf883ac1f1fd72eda2717b82f66ffcb
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the change the eval fails as:

    error: function 'anonymous lambda' called with unexpected argument 'rev-prefix'
---
 pkgs/by-name/da/darktable/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/da/darktable/package.nix b/pkgs/by-name/da/darktable/package.nix
index 8545d57c91ea..d9dd9c67df11 100644
--- a/pkgs/by-name/da/darktable/package.nix
+++ b/pkgs/by-name/da/darktable/package.nix
@@ -62,7 +62,7 @@
   gtk-mac-integration,
 
   versionCheckHook,
-  nix-update-script,
+  gitUpdater,
 }:
 
 stdenv.mkDerivation rec {
@@ -171,7 +171,8 @@ stdenv.mkDerivation rec {
   versionCheckProgramArg = [ "--version" ];
   doInstallCheck = true;
 
-  passthru.updateScript = nix-update-script {
+  passthru.updateScript = gitUpdater {
+    url = "https://github.com/darktable-org/darktable.git";
     rev-prefix = "release-";
   };
 
