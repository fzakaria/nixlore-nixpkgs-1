From: "Logan Devine" <logan@zirco.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] adminerevo: drop
Date: Fri, 11 Dec 2026 19:27:35 +0000
Message-ID: <600969.patch.48e055aa7f5c@nixpkgs.nixlore.dev>
In-Reply-To: <600969@nixpkgs.nixlore.dev>
References: <600969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600969/commits/48e055aa7f5c4ed36c3f3fb93f975383cb88e8bb
X-GitHub-Login: thetayloredman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/release-notes/rl-2705.section.md   |  2 +
 pkgs/by-name/ad/adminerevo/index.php   | 35 ------------
 pkgs/by-name/ad/adminerevo/package.nix | 75 --------------------------
 pkgs/top-level/aliases.nix             |  1 +
 4 files changed, 3 insertions(+), 110 deletions(-)
 delete mode 100644 pkgs/by-name/ad/adminerevo/index.php
 delete mode 100644 pkgs/by-name/ad/adminerevo/package.nix

diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
index f3f279c07725..900bd25dc810 100644
--- a/doc/release-notes/rl-2705.section.md
+++ b/doc/release-notes/rl-2705.section.md
@@ -32,6 +32,8 @@
 
 - `secretive` has been updated from 3.0.4 to 4.0.0, which requires macOS 15 or later. See the [upstream release notes](https://github.com/maxgoedjen/secretive/releases/tag/v4.0.0).
 
+- `adminerevo` has been removed due to being archived upstream.
+
 - The `velero` 1.19.0 server skips existing Restic backups during sync and can no longer restore them.
   If a `BackupStorageLocation` or `VolumeSnapshotLocation` uses `spec.config.credentialsFile`, switch to a Kubernetes Secret referenced by `spec.credential`.
   See the [upstream release notes](https://github.com/velero-io/velero/releases/tag/v1.19.0#breaking-changes).
diff --git a/pkgs/by-name/ad/adminerevo/index.php b/pkgs/by-name/ad/adminerevo/index.php
deleted file mode 100644
index 838b5948ae4d..000000000000
--- a/pkgs/by-name/ad/adminerevo/index.php
+++ /dev/null
@@ -1,35 +0,0 @@
-<?php
-
-namespace nixos {
-	function adminer_object() {
-		require_once(__DIR__ . '/plugins/plugin.php');
-
-		$plugins = [];
-		if (file_exists(__DIR__ . '/plugins.json')) {
-			$names = json_decode(file_get_contents(__DIR__ . '/plugins.json'), true);
-
-			foreach ($names as $name) {
-				$plugin = __DIR__ . '/plugins/' . $name . '.php';
-				if (is_readable($plugin)) {
-					require($plugin);
-
-					preg_match_all('/(\w+)/', $name, $matches);
-
-					$className = 'Adminer'. implode('', array_map('ucfirst', $matches[1]));
-
-					$plugins[] = new $className;
-				}
-			}
-		}
-
-		return new \AdminerPlugin($plugins);
-	}
-}
-
-namespace {
-	function adminer_object() {
-		return \nixos\adminer_object();
-	}
-
-	require(__DIR__ . '/adminer.php');
-}
diff --git a/pkgs/by-name/ad/adminerevo/package.nix b/pkgs/by-name/ad/adminerevo/package.nix
deleted file mode 100644
index 5c7e99c4fa21..000000000000
--- a/pkgs/by-name/ad/adminerevo/package.nix
+++ /dev/null
@@ -1,75 +0,0 @@
-{
-  lib,
-  pkgs,
-  stdenvNoCC,
-  fetchFromGitHub,
-  php,
-  nix-update-script,
-  theme ? null,
-  plugins ? [ ],
-}:
-
-stdenvNoCC.mkDerivation (finalAttrs: {
-  version = "4.8.4";
-  pname = "adminerevo";
-
-  src = fetchFromGitHub {
-    owner = "adminerevo";
-    repo = "adminerevo";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-cyKSwzoVbS/0Fiv02kFIF4MTOqzpKSEFwwUwS4yqL6Q=";
-    fetchSubmodules = true;
-  };
-
-  nativeBuildInputs = [
-    php
-  ];
-
-  buildPhase = ''
-    runHook preBuild
-
-    php compile.php
-
-    runHook postBuild
-  '';
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir $out
-    cp adminer-${finalAttrs.version}.php $out/adminer.php
-    cp ${./index.php} $out/index.php
-
-    ${lib.optionalString (theme != null) ''
-      cp designs/${theme}/adminer.css $out/adminer.css
-    ''}
-
-    # Copy base plugin
-    mkdir -p $out/plugins
-    cp plugins/plugin.php $out/plugins/plugin.php
-
-    ${lib.optionalString (plugins != [ ]) ''
-      cp plugins/*.php $out/plugins/
-      cp ${pkgs.writeText "$out/plugins.json" ''
-        ${toString (builtins.toJSON plugins)}
-      ''} $out/plugins.json
-    ''}
-
-    runHook postInstall
-  '';
-
-  passthru = {
-    updateScript = nix-update-script { };
-  };
-
-  meta = {
-    description = "Database management in a single PHP file";
-    homepage = "https://github.com/adminerevo/adminerevo";
-    license = with lib.licenses; [
-      asl20
-      gpl2Only
-    ];
-    maintainers = [ ];
-    platforms = lib.platforms.all;
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 4ffc1b3f86b0..6e99a2812aee 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -283,6 +283,7 @@ mapAliases {
   adjustor = throw "adjustor has been removed as it part of the 'handheld-daemon' package"; # Added 2025-11-16
   adl = throw "'adl' has been removed as it is archived upstream"; # Added 2026-08-16
   adminer-pematon = throw "'adminer-pematon' has been renamed to/replaced by 'adminneo'"; # Converted to throw 2025-10-27
+  adminerevo = throw "'adminerevo' has been removed as it is archived upstream"; # Added 2026-12-11
   adminerneo = throw "'adminerneo' has been renamed to/replaced by 'adminneo'"; # Converted to throw 2025-10-27
   adobe-reader = throw "'adobe-reader' has been removed, as it was broken, outdated and insecure"; # Added 2025-05-31
   aefs = throw "'aefs' has been removed, as it depends on unsupported fuse2 and unmaintained upstream"; # Added 2026-05-30
