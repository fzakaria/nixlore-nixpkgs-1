From: "Leah Amelia Chen" <hi@pluie.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wikiman: package sources
Date: Thu, 05 Jun 2025 21:30:01 +0000
Message-ID: <414346.patch.aa9a75dda6cb@nixpkgs.nixlore.dev>
In-Reply-To: <414346@nixpkgs.nixlore.dev>
References: <414346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414346/commits/aa9a75dda6cba69d49c050da771e76c01a69a474
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #414184
---
 pkgs/by-name/wi/wikiman/fix-paths.patch | 47 +++++------------------
 pkgs/by-name/wi/wikiman/package.nix     | 50 ++++++++++++++++++++++---
 pkgs/by-name/wi/wikiman/sources.json    | 27 +++++++++++++
 pkgs/by-name/wi/wikiman/update.nu       | 48 ++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix         |  2 +
 5 files changed, 130 insertions(+), 44 deletions(-)
 create mode 100644 pkgs/by-name/wi/wikiman/sources.json
 create mode 100755 pkgs/by-name/wi/wikiman/update.nu

diff --git a/pkgs/by-name/wi/wikiman/fix-paths.patch b/pkgs/by-name/wi/wikiman/fix-paths.patch
index d4e291d2b9a3..485009bcc75d 100644
--- a/pkgs/by-name/wi/wikiman/fix-paths.patch
+++ b/pkgs/by-name/wi/wikiman/fix-paths.patch
@@ -1,44 +1,15 @@
 diff --git a/wikiman.sh b/wikiman.sh
-index 994c0b7..49bfc4b 100755
+index 994c0b7..95f4616 100755
 --- a/wikiman.sh
 +++ b/wikiman.sh
-@@ -50,38 +50,7 @@ if printenv WIKIMAN_TUI_PREVIEW >/dev/null; then
- fi
- 
- init() {
--
--	# BSD compatibility: Installation prefix
--
--	case "$(dirname "$0")" in
--		"$HOME/bin"|"$HOME/.local/bin")
--			conf_sys_usr="$HOME/.local/share";
--			conf_sys_etc="${XDG_CONFIG_HOME:-"$HOME/.config"}/wikiman";;
--		'/bin'|'/sbin'|'/usr/bin'|'/usr/sbin')
--			conf_sys_usr='/usr';
--			conf_sys_etc='/etc';;
--		'/usr/local/bin'|'/usr/local/sbin')
--			conf_sys_usr='/usr/local';
--			conf_sys_etc='/usr/local/etc';;
--		*)
--			case "$(dirname "$(command -v wikiman)")" in
--				"$HOME/bin"|"$HOME/.local/bin")
--					>&2 echo 'warning: unsupported installation path, using fallback for user install' ;
--					conf_sys_usr="$HOME/.local/share";
--					conf_sys_etc="${XDG_CONFIG_HOME:-"$HOME/.config"}/wikiman";;
--				'/bin'|'/sbin'|'/usr/bin'|'/usr/sbin')
--					>&2 echo 'warning: unsupported installation path, using fallback for Linux' ;
--					conf_sys_usr='/usr';
--					conf_sys_etc='/etc';;
--				'/usr/local/bin'|'/usr/local/sbin')
--					>&2 echo 'warning: unsupported installation path, using fallback for BSD' ;
--					conf_sys_usr='/usr/local';
--					conf_sys_etc='/usr/local/etc';;
--				*)
+@@ -78,8 +78,8 @@ init() {
+ 					conf_sys_usr='/usr/local';
+ 					conf_sys_etc='/usr/local/etc';;
+ 				*)
 -					>&2 echo 'error: unsupported installation path - failed to establish fallback' ;
 -					exit 5;;
--			esac;;
--	esac
-+	conf_sys_etc="/etc"
++				  # NixOS fallback
++					conf_sys_etc="/etc"
+ 			esac;;
+ 	esac
  
- 	export conf_sys_usr
- 	export conf_sys_etc
diff --git a/pkgs/by-name/wi/wikiman/package.nix b/pkgs/by-name/wi/wikiman/package.nix
index 2c4a8daeea9b..53ae626ea999 100644
--- a/pkgs/by-name/wi/wikiman/package.nix
+++ b/pkgs/by-name/wi/wikiman/package.nix
@@ -11,7 +11,8 @@
   coreutils,
   parallel,
 
-  nix-update-script,
+  fetchzip,
+  sources ? [ ],
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "wikiman";
@@ -26,14 +27,23 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
   patches = [ ./fix-paths.patch ];
 
+  # Allow wikiman to use symlinked sources
+  postPatch = ''
+    substituteInPlace wikiman.sh sources/*.sh --replace-fail '-type f' '-type f,l'
+  '';
+
   nativeBuildInputs = [ makeWrapper ];
 
   makeFlags = [ "prefix=${placeholder "out"}" ];
 
-  postInstall = ''
-    mv $out/usr/* $out
-    rmdir $out/usr
-  '';
+  postInstall =
+    ''
+      mv $out/usr/* $out
+      rmdir $out/usr
+    ''
+    + lib.concatMapStringsSep "\n" (v: ''
+      ln -s ${v}/share/doc/* -t $out/share/doc
+    '') sources;
 
   postFixup =
     let
@@ -55,7 +65,35 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   # Couldn't do a versionCheckHook since the script fails when no sources are found.
   # Even when just printing the version. Yeah.
 
-  passthru.updateScript = nix-update-script { };
+  passthru = {
+    updateScript = ./update.nu;
+
+    sources = lib.pipe ./sources.json [
+      lib.importJSON
+      (map (v: {
+        inherit (v) name;
+        value = stdenvNoCC.mkDerivation {
+          pname = "wikiman-source-${v.name}";
+          inherit (finalAttrs) version;
+
+          src = fetchzip {
+            inherit (v) url hash;
+          };
+
+          dontConfigure = true;
+          dontBuild = true;
+
+          installPhase = ''
+            runHook preInstall
+            mkdir -p $out/share
+            cp -r $src/share/doc $out/share
+            runHook postInstall
+          '';
+        };
+      }))
+      lib.listToAttrs
+    ];
+  };
 
   meta = {
     description = "Offline search engine for manual pages, Arch Wiki, Gentoo Wiki and other documentation";
diff --git a/pkgs/by-name/wi/wikiman/sources.json b/pkgs/by-name/wi/wikiman/sources.json
new file mode 100644
index 000000000000..ea331c0ce979
--- /dev/null
+++ b/pkgs/by-name/wi/wikiman/sources.json
@@ -0,0 +1,27 @@
+[
+  {
+    "name": "arch-wiki",
+    "url": "https://github.com/filiparag/wikiman/releases/download/2.14.1/arch-wiki_20250519.source.tar.xz",
+    "hash": "sha256-uqE6fUVFPCo7WRmU+s1DIcS+vknF8SBFVZv6WsWMnMQ="
+  },
+  {
+    "name": "devdocs",
+    "url": "https://github.com/filiparag/wikiman/releases/download/2.14.1/devdocs_20250519.source.tar.xz",
+    "hash": "sha256-e8uqArqdr6Ubuebk/fQtZSwX8Jzj0Xpbp3Ho2FxJsUg="
+  },
+  {
+    "name": "freebsd-docs",
+    "url": "https://github.com/filiparag/wikiman/releases/download/2.14.1/freebsd-docs_20250519.source.tar.xz",
+    "hash": "sha256-HrCRvZSJawnhF09CaBCJywm9i0sFMpzt7A90aD0BAKc="
+  },
+  {
+    "name": "gentoo-wiki",
+    "url": "https://github.com/filiparag/wikiman/releases/download/2.14.1/gentoo-wiki_20250520.source.tar.xz",
+    "hash": "sha256-8Js31Kbev3X2WxCTc7/uNyP7JHvoOaa5squ1C4Ca6lw="
+  },
+  {
+    "name": "tldr-pages",
+    "url": "https://github.com/filiparag/wikiman/releases/download/2.14.1/tldr-pages_20250519.source.tar.xz",
+    "hash": "sha256-J72X7VBxeNcnuTxRrzg3ydRNxCV5kspVrxPXxEXuG4o="
+  }
+]
\ No newline at end of file
diff --git a/pkgs/by-name/wi/wikiman/update.nu b/pkgs/by-name/wi/wikiman/update.nu
new file mode 100755
index 000000000000..279184034a9b
--- /dev/null
+++ b/pkgs/by-name/wi/wikiman/update.nu
@@ -0,0 +1,48 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i nu -p nushell common-updater-scripts
+
+# Update wikiman itself
+# =====================
+print -e "Updating wikiman..."
+
+let current_version = nix-instantiate --eval -E "with import ./. {}; wikiman.version or (lib.getVersion wikiman)"
+  | str trim -c '"'
+
+let latest_version = list-git-tags --url=https://github.com/filiparag/wikiman
+  | lines
+  | sort --natural
+  | where ($it =~ '^[\d.]+$')
+  | last
+
+if $current_version == $latest_version {
+  print -e "Wikiman is up to date!"
+  exit 0
+}
+
+update-source-version wikiman $latest_version
+print -e $"Wikiman has been updated from ($current_version) to ($latest_version)!"
+
+# Update sources
+# ==============
+# This part is essentially what the upstream Makefile does when building
+# sources, except that this solution isn't nearly as cursed. I mean, who
+# parses JSON via an awk script that is first compressed with xz, base64-
+# encoded and then inlined within the Makefile?
+print -e "Updating wikiman sources..."
+
+http get $'https://api.github.com/repos/filiparag/wikiman/releases/tags/($latest_version)'
+  | $in.assets
+  | where name ends-with '.source.tar.xz'
+  | par-each { |source| {
+    name: ($source.name | split row '_' | $in.0),
+    url: $source.browser_download_url,
+    hash: (
+      nix store prefetch-file --unpack --json $source.browser_download_url
+        | from json
+        | get hash
+    )
+  } }
+  # Make it deterministic
+  | sort-by name
+  | to json
+  | save --force $'(pwd)/pkgs/by-name/wi/wikiman/sources.json'
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9b4db4c33be0..a27259f98245 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14552,6 +14552,8 @@ with pkgs;
     electron = electron_34;
   };
 
+  wikiman-sources = wikiman.sources;
+
   inherit (windowmaker) dockapps;
 
   wofi-pass = callPackage ../../pkgs/tools/security/pass/wofi-pass.nix { };
