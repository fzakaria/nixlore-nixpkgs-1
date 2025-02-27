From: "John Titor" <50095635+JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] adminneo: change package name upstream changed name again, from adminerneo to adminneo.
Date: Thu, 27 Feb 2025 09:05:03 +0000
Message-ID: <385506.patch.472418033f95@nixpkgs.nixlore.dev>
In-Reply-To: <385506@nixpkgs.nixlore.dev>
References: <385506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385506/commits/472418033f95fcf82893907685e85b53a03428fd
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently its due to a trademark violation.
https://github.com/adminneo-org/adminneo/discussions/57
New url is now: https://github.com/adminneo-org/adminneo

Signed-off-by: John Titor <50095635+JohnRTitor@users.noreply.github.com>
---
 pkgs/by-name/ad/adminerneo/index.php   | 45 ---------------
 pkgs/by-name/ad/adminerneo/package.nix | 76 --------------------------
 pkgs/by-name/ad/adminneo/index.php     | 45 +++++++++++++++
 pkgs/by-name/ad/adminneo/package.nix   | 76 ++++++++++++++++++++++++++
 pkgs/top-level/aliases.nix             |  3 +-
 5 files changed, 123 insertions(+), 122 deletions(-)
 delete mode 100644 pkgs/by-name/ad/adminerneo/index.php
 delete mode 100644 pkgs/by-name/ad/adminerneo/package.nix
 create mode 100644 pkgs/by-name/ad/adminneo/index.php
 create mode 100644 pkgs/by-name/ad/adminneo/package.nix

diff --git a/pkgs/by-name/ad/adminerneo/index.php b/pkgs/by-name/ad/adminerneo/index.php
deleted file mode 100644
index ea45735f92fc..000000000000
--- a/pkgs/by-name/ad/adminerneo/index.php
+++ /dev/null
@@ -1,45 +0,0 @@
-<?php
-
-declare(strict_types=1);
-
-namespace nixos {
-    use AdminerPlugin;
-
-    use function sprintf;
-
-    function adminer_object(): object
-    {
-        require_once __DIR__ . '/plugins/plugin.php';
-
-        if (!file_exists(__DIR__ . '/plugins.json')) {
-            return new AdminerPlugin();
-        }
-
-        $plugins = array_map(
-            static function (string $name): ?object {
-                $plugin = sprintf('%s/plugins/%s.php', __DIR__, $name);
-
-                if (!is_readable($plugin)) {
-                    return null;
-                }
-
-                require $plugin;
-
-                preg_match_all('/(\w+)/', $name, $matches);
-
-                return new sprintf('Adminer%s', implode('', array_map('ucfirst', $matches[1])));
-            },
-            json_decode(file_get_contents(sprintf('%s/plugins.json', __DIR__), true))
-        );
-
-        return new AdminerPlugin(array_filter($plugins));
-    }
-}
-
-namespace {
-	function adminer_object() {
-		return \nixos\adminer_object();
-	}
-
-	require(__DIR__ . '/adminer.php');
-}
diff --git a/pkgs/by-name/ad/adminerneo/package.nix b/pkgs/by-name/ad/adminerneo/package.nix
deleted file mode 100644
index 83314d2070d5..000000000000
--- a/pkgs/by-name/ad/adminerneo/package.nix
+++ /dev/null
@@ -1,76 +0,0 @@
-{
-  lib,
-  stdenvNoCC,
-  fetchFromGitHub,
-  php,
-  writeText,
-  nix-update-script,
-  theme ? null,
-  plugins ? [ ],
-}:
-stdenvNoCC.mkDerivation (finalAttrs: {
-  pname = "adminerneo";
-  version = "4.14";
-
-  src = fetchFromGitHub {
-    owner = "adminerneo";
-    repo = "adminerneo";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-GxkITh6Hh7E6qKEsCYs8M1xLeCbdI1WQqM1Zjdb6BVE=";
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
-    cp export/adminer-${finalAttrs.version}.php $out/adminer.php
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
-      cp ${writeText "$out/plugins.json" ''
-        ${toString (builtins.toJSON plugins)}
-      ''} $out/plugins.json
-    ''}
-
-    runHook postInstall
-  '';
-
-  passthru = {
-    updateScript = nix-update-script { };
-    indexPHP = ./index.php;
-  };
-
-  meta = {
-    description = "Database management in a single PHP file (fork of Adminer)";
-    homepage = "https://github.com/adminerneo/adminerneo";
-    license = with lib.licenses; [
-      asl20
-      gpl2Only
-    ];
-    maintainers = with lib.maintainers; [
-      johnrtitor
-    ];
-    platforms = lib.platforms.all;
-  };
-})
diff --git a/pkgs/by-name/ad/adminneo/index.php b/pkgs/by-name/ad/adminneo/index.php
new file mode 100644
index 000000000000..ea45735f92fc
--- /dev/null
+++ b/pkgs/by-name/ad/adminneo/index.php
@@ -0,0 +1,45 @@
+<?php
+
+declare(strict_types=1);
+
+namespace nixos {
+    use AdminerPlugin;
+
+    use function sprintf;
+
+    function adminer_object(): object
+    {
+        require_once __DIR__ . '/plugins/plugin.php';
+
+        if (!file_exists(__DIR__ . '/plugins.json')) {
+            return new AdminerPlugin();
+        }
+
+        $plugins = array_map(
+            static function (string $name): ?object {
+                $plugin = sprintf('%s/plugins/%s.php', __DIR__, $name);
+
+                if (!is_readable($plugin)) {
+                    return null;
+                }
+
+                require $plugin;
+
+                preg_match_all('/(\w+)/', $name, $matches);
+
+                return new sprintf('Adminer%s', implode('', array_map('ucfirst', $matches[1])));
+            },
+            json_decode(file_get_contents(sprintf('%s/plugins.json', __DIR__), true))
+        );
+
+        return new AdminerPlugin(array_filter($plugins));
+    }
+}
+
+namespace {
+	function adminer_object() {
+		return \nixos\adminer_object();
+	}
+
+	require(__DIR__ . '/adminer.php');
+}
diff --git a/pkgs/by-name/ad/adminneo/package.nix b/pkgs/by-name/ad/adminneo/package.nix
new file mode 100644
index 000000000000..a3dea6454592
--- /dev/null
+++ b/pkgs/by-name/ad/adminneo/package.nix
@@ -0,0 +1,76 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  php,
+  writeText,
+  nix-update-script,
+  theme ? null,
+  plugins ? [ ],
+}:
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "adminneo";
+  version = "4.14";
+
+  src = fetchFromGitHub {
+    owner = "adminneo-org";
+    repo = "adminneo";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-GxkITh6Hh7E6qKEsCYs8M1xLeCbdI1WQqM1Zjdb6BVE=";
+  };
+
+  nativeBuildInputs = [
+    php
+  ];
+
+  buildPhase = ''
+    runHook preBuild
+
+    php compile.php
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir $out
+    cp export/adminer-${finalAttrs.version}.php $out/adminer.php
+    cp ${./index.php} $out/index.php
+
+    ${lib.optionalString (theme != null) ''
+      cp designs/${theme}/adminer.css $out/adminer.css
+    ''}
+
+    # Copy base plugin
+    mkdir -p $out/plugins
+    cp plugins/plugin.php $out/plugins/plugin.php
+
+    ${lib.optionalString (plugins != [ ]) ''
+      cp plugins/*.php $out/plugins/
+      cp ${writeText "$out/plugins.json" ''
+        ${toString (builtins.toJSON plugins)}
+      ''} $out/plugins.json
+    ''}
+
+    runHook postInstall
+  '';
+
+  passthru = {
+    updateScript = nix-update-script { };
+    indexPHP = ./index.php;
+  };
+
+  meta = {
+    description = "Database management in a single PHP file (fork of Adminer)";
+    homepage = "https://github.com/adminneo-org/adminneo";
+    license = with lib.licenses; [
+      asl20
+      gpl2Only
+    ];
+    maintainers = with lib.maintainers; [
+      johnrtitor
+    ];
+    platforms = lib.platforms.all;
+  };
+})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index f09f526d513f..84b4eb58208f 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -119,7 +119,8 @@ mapAliases {
   a4term = a4; # Added 2023-10-06
   acorn = throw "acorn has been removed as the upstream project was archived"; # Added 2024-04-27
   acousticbrainz-client = throw "acousticbrainz-client has been removed since the AcousticBrainz project has been shut down"; # Added 2024-06-04
-  adminer-pematon = adminerneo; # Added 2024-02-20
+  adminer-pematon = adminneo; # Added 2025-02-20
+  adminerneo = adminneo; # Added 2025-02-27
   adtool = throw "'adtool' has been removed, as it was broken and unmaintained";
   adom = throw "'adom' has been removed, as it was broken and unmaintained"; # added 2024-05-09
   adoptopenjdk-bin = throw "adoptopenjdk has been removed as the upstream project is deprecated. Consider using `temurin-bin`"; # Added 2024-05-09
