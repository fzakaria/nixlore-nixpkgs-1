From: "John Titor" <50095635+JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] adminerneo: rename from adminer-pematon
Date: Thu, 20 Feb 2025 08:33:32 +0000
Message-ID: <383598.patch.2a6eefe2fdbd@nixpkgs.nixlore.dev>
In-Reply-To: <383598@nixpkgs.nixlore.dev>
References: <383598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383598/commits/2a6eefe2fdbdfe90a4b5ea9922c14e688694eaec
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/pematon/adminer now redirects to https://github.com/adminerneo/adminerneo
Related upstream commit: https://github.com/adminerneo/adminerneo/commit/5490c1654ceb66f676c3c0be0a5d679ad7b0fc6d

This commit renames the adminer-pematon package to adminerneo.
Additionally it adds an alias for backwards compatibility.
---
 pkgs/by-name/ad/adminer-pematon/index.php   | 45 -------------
 pkgs/by-name/ad/adminer-pematon/package.nix | 75 ---------------------
 pkgs/by-name/ad/adminerneo/index.php        | 45 +++++++++++++
 pkgs/by-name/ad/adminerneo/package.nix      | 75 +++++++++++++++++++++
 pkgs/top-level/aliases.nix                  |  1 +
 5 files changed, 121 insertions(+), 120 deletions(-)
 delete mode 100644 pkgs/by-name/ad/adminer-pematon/index.php
 delete mode 100644 pkgs/by-name/ad/adminer-pematon/package.nix
 create mode 100644 pkgs/by-name/ad/adminerneo/index.php
 create mode 100644 pkgs/by-name/ad/adminerneo/package.nix

diff --git a/pkgs/by-name/ad/adminer-pematon/index.php b/pkgs/by-name/ad/adminer-pematon/index.php
deleted file mode 100644
index ea45735f92fc..000000000000
--- a/pkgs/by-name/ad/adminer-pematon/index.php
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
diff --git a/pkgs/by-name/ad/adminer-pematon/package.nix b/pkgs/by-name/ad/adminer-pematon/package.nix
deleted file mode 100644
index 7238bfbf3b55..000000000000
--- a/pkgs/by-name/ad/adminer-pematon/package.nix
+++ /dev/null
@@ -1,75 +0,0 @@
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
-  pname = "adminer-pematon";
-  version = "4.13";
-
-  src = fetchFromGitHub {
-    owner = "pematon";
-    repo = "adminer";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-7kSQl4Ch9S+680FZBsO6ynsyF1GCkT8BPpBONmeJF9U=";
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
-    cp temp/adminer-${finalAttrs.version}.php $out/adminer.php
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
-  };
-
-  meta = {
-    description = "Database management in a single PHP file (Pematon fork)";
-    homepage = "https://github.com/pematon/adminer";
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
diff --git a/pkgs/by-name/ad/adminerneo/index.php b/pkgs/by-name/ad/adminerneo/index.php
new file mode 100644
index 000000000000..ea45735f92fc
--- /dev/null
+++ b/pkgs/by-name/ad/adminerneo/index.php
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
diff --git a/pkgs/by-name/ad/adminerneo/package.nix b/pkgs/by-name/ad/adminerneo/package.nix
new file mode 100644
index 000000000000..3e63c6c1a3a3
--- /dev/null
+++ b/pkgs/by-name/ad/adminerneo/package.nix
@@ -0,0 +1,75 @@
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
+  pname = "adminerneo";
+  version = "4.13";
+
+  src = fetchFromGitHub {
+    owner = "adminerneo";
+    repo = "adminerneo";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-7kSQl4Ch9S+680FZBsO6ynsyF1GCkT8BPpBONmeJF9U=";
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
+    cp temp/adminer-${finalAttrs.version}.php $out/adminer.php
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
+  };
+
+  meta = {
+    description = "Database management in a single PHP file (fork of Adminer)";
+    homepage = "https://github.com/adminerneo/adminerneo";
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
index a902583045ee..d881c5038c90 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -70,6 +70,7 @@ mapAliases {
   a4term = a4; # Added 2023-10-06
   acorn = throw "acorn has been removed as the upstream project was archived"; # Added 2024-04-27
   acousticbrainz-client = throw "acousticbrainz-client has been removed since the AcousticBrainz project has been shut down"; # Added 2024-06-04
+  adminer-pematon = adminerneo; # Added 2024-02-20
   adtool = throw "'adtool' has been removed, as it was broken and unmaintained";
   adom = throw "'adom' has been removed, as it was broken and unmaintained"; # added 2024-05-09
   adoptopenjdk-bin = throw "adoptopenjdk has been removed as the upstream project is deprecated. Consider using `temurin-bin`"; # Added 2024-05-09
