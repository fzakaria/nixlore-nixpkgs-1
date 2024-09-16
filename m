From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] nix-update-script: migrate to nix-update package
Date: Mon, 16 Sep 2024 21:03:48 +0000
Message-ID: <342397.patch.23c316282ed1@nixpkgs.nixlore.dev>
In-Reply-To: <342397@nixpkgs.nixlore.dev>
References: <342397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342397/commits/23c316282ed184bd04e130bbceefd2923d171732
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nix-update/nix-update-script.nix | 7 +++++++
 pkgs/by-name/ni/nix-update/package.nix           | 5 +++++
 pkgs/common-updater/nix-update.nix               | 7 -------
 pkgs/top-level/all-packages.nix                  | 2 +-
 4 files changed, 13 insertions(+), 8 deletions(-)
 create mode 100644 pkgs/by-name/ni/nix-update/nix-update-script.nix
 delete mode 100644 pkgs/common-updater/nix-update.nix

diff --git a/pkgs/by-name/ni/nix-update/nix-update-script.nix b/pkgs/by-name/ni/nix-update/nix-update-script.nix
new file mode 100644
index 000000000000..342b1677c6de
--- /dev/null
+++ b/pkgs/by-name/ni/nix-update/nix-update-script.nix
@@ -0,0 +1,7 @@
+{ lib, nix-update }:
+
+{ attrPath ? null
+, extraArgs ? [ ]
+}:
+
+[ "${lib.getExe nix-update}" ] ++ extraArgs ++ lib.optional (attrPath != null) attrPath
diff --git a/pkgs/by-name/ni/nix-update/package.nix b/pkgs/by-name/ni/nix-update/package.nix
index bb645c7d788c..7b2a16216da9 100644
--- a/pkgs/by-name/ni/nix-update/package.nix
+++ b/pkgs/by-name/ni/nix-update/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  callPackage,
   fetchFromGitHub,
   nix,
   nix-prefetch-git,
@@ -40,6 +41,10 @@ python3Packages.buildPythonApplication rec {
     runHook postCheck
   '';
 
+  passthru = {
+    nix-update-script = callPackage ./nix-update-script.nix { };
+  };
+
   meta = {
     homepage = "https://github.com/Mic92/nix-update/";
     description = "Swiss-knife for updating nix packages";
diff --git a/pkgs/common-updater/nix-update.nix b/pkgs/common-updater/nix-update.nix
deleted file mode 100644
index 342b1677c6de..000000000000
--- a/pkgs/common-updater/nix-update.nix
+++ /dev/null
@@ -1,7 +0,0 @@
-{ lib, nix-update }:
-
-{ attrPath ? null
-, extraArgs ? [ ]
-}:
-
-[ "${lib.getExe nix-update}" ] ++ extraArgs ++ lib.optional (attrPath != null) attrPath
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4578b4c46e48..71430d1a68b7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -139,7 +139,7 @@ with pkgs;
 
   unstableGitUpdater = callPackage ../common-updater/unstable-updater.nix { };
 
-  nix-update-script = callPackage ../common-updater/nix-update.nix { };
+  inherit (nix-update) nix-update-script;
 
   ### Push NixOS tests inside the fixed point
 
