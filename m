From: "Maxwell Rupp" <gig@gignsky.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/28] nixos/nufetch: moved patched neofetch package to module path
Date: Wed, 28 May 2025 15:49:04 +0000
Message-ID: <411780.patch.555823a2159f@nixpkgs.nixlore.dev>
In-Reply-To: <411780@nixpkgs.nixlore.dev>
References: <411780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411780/commits/555823a2159f636a982d5d6ab414448a9570bc78
X-GitHub-Login: gignsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/nufetch/package.nix    | 20 ++++++++++++++
 .../patches/neofetch-nixos-module.patch       | 26 +++++++++++++++++++
 .../nu/nufetch-for-nixos-module/package.nix   | 20 --------------
 .../patches/neofetch-nixos-module.patch       | 26 -------------------
 4 files changed, 46 insertions(+), 46 deletions(-)
 create mode 100644 nixos/modules/programs/nufetch/package.nix
 create mode 100644 nixos/modules/programs/nufetch/patches/neofetch-nixos-module.patch
 delete mode 100644 pkgs/by-name/nu/nufetch-for-nixos-module/package.nix
 delete mode 100644 pkgs/by-name/nu/nufetch-for-nixos-module/patches/neofetch-nixos-module.patch

diff --git a/nixos/modules/programs/nufetch/package.nix b/nixos/modules/programs/nufetch/package.nix
new file mode 100644
index 000000000000..5d2ac60f17a4
--- /dev/null
+++ b/nixos/modules/programs/nufetch/package.nix
@@ -0,0 +1,20 @@
+{
+  lib,
+  stdenv,
+  pkgs,
+  nixosTests,
+}:
+
+pkgs.neofetch.overrideAttrs (old: {
+  pname = "nufetch-for-nixos-module";
+  patches = (old.patches or [ ]) ++ [ ./patches/neofetch-nixos-module.patch ];
+  meta = old.meta // {
+    description = "A patched version of neofetch for the nufetch NixOS module";
+    homepage = "https://github.com/gignsky/nufetch";
+    license = lib.licenses.gpl3;
+    maintainers = with lib.maintainers; [ gignsky ];
+  };
+  passthru.tests = {
+    nufetch = nixosTests.nufetch;
+  };
+})
diff --git a/nixos/modules/programs/nufetch/patches/neofetch-nixos-module.patch b/nixos/modules/programs/nufetch/patches/neofetch-nixos-module.patch
new file mode 100644
index 000000000000..d3b9f78f559f
--- /dev/null
+++ b/nixos/modules/programs/nufetch/patches/neofetch-nixos-module.patch
@@ -0,0 +1,26 @@
+--- b/neofetch	1969-12-31 19:00:01.000000000 -0500
++++ a/neofetch	2025-05-26 20:48:52.399560225 -0400
+@@ -4779,16 +4779,16 @@
+         err "Config: Sourced user config. (${config_file})"
+         return
+ 
+-    elif [[ -f "${XDG_CONFIG_HOME}/neofetch/config.conf" ]]; then
+-        source "${XDG_CONFIG_HOME}/neofetch/config.conf"
+-        err "Config: Sourced user config.    (${XDG_CONFIG_HOME}/neofetch/config.conf)"
++    elif [[ -f "/etc/nufetch.conf" ]]; then
++        source "/etc/nufetch.conf"
++        err "Config: Sourced user config.    (/etc/nufetch.conf)"
+ 
+-    elif [[ -f "${XDG_CONFIG_HOME}/neofetch/config" ]]; then
+-        source "${XDG_CONFIG_HOME}/neofetch/config"
+-        err "Config: Sourced user config.    (${XDG_CONFIG_HOME}/neofetch/config)"
++    elif [[ -f "/etc/nufetch" ]]; then
++        source "/etc/nufetch"
++        err "Config: Sourced user config.    (/etc/nufetch)"
+ 
+     elif [[ -z "$no_config" ]]; then
+-        config_file="${XDG_CONFIG_HOME}/neofetch/config.conf"
++        config_file="/etc/nufetch.conf"
+ 
+         # The config file doesn't exist, create it.
+         mkdir -p "${XDG_CONFIG_HOME}/neofetch/"
diff --git a/pkgs/by-name/nu/nufetch-for-nixos-module/package.nix b/pkgs/by-name/nu/nufetch-for-nixos-module/package.nix
deleted file mode 100644
index 5d2ac60f17a4..000000000000
--- a/pkgs/by-name/nu/nufetch-for-nixos-module/package.nix
+++ /dev/null
@@ -1,20 +0,0 @@
-{
-  lib,
-  stdenv,
-  pkgs,
-  nixosTests,
-}:
-
-pkgs.neofetch.overrideAttrs (old: {
-  pname = "nufetch-for-nixos-module";
-  patches = (old.patches or [ ]) ++ [ ./patches/neofetch-nixos-module.patch ];
-  meta = old.meta // {
-    description = "A patched version of neofetch for the nufetch NixOS module";
-    homepage = "https://github.com/gignsky/nufetch";
-    license = lib.licenses.gpl3;
-    maintainers = with lib.maintainers; [ gignsky ];
-  };
-  passthru.tests = {
-    nufetch = nixosTests.nufetch;
-  };
-})
diff --git a/pkgs/by-name/nu/nufetch-for-nixos-module/patches/neofetch-nixos-module.patch b/pkgs/by-name/nu/nufetch-for-nixos-module/patches/neofetch-nixos-module.patch
deleted file mode 100644
index d3b9f78f559f..000000000000
--- a/pkgs/by-name/nu/nufetch-for-nixos-module/patches/neofetch-nixos-module.patch
+++ /dev/null
@@ -1,26 +0,0 @@
---- b/neofetch	1969-12-31 19:00:01.000000000 -0500
-+++ a/neofetch	2025-05-26 20:48:52.399560225 -0400
-@@ -4779,16 +4779,16 @@
-         err "Config: Sourced user config. (${config_file})"
-         return
- 
--    elif [[ -f "${XDG_CONFIG_HOME}/neofetch/config.conf" ]]; then
--        source "${XDG_CONFIG_HOME}/neofetch/config.conf"
--        err "Config: Sourced user config.    (${XDG_CONFIG_HOME}/neofetch/config.conf)"
-+    elif [[ -f "/etc/nufetch.conf" ]]; then
-+        source "/etc/nufetch.conf"
-+        err "Config: Sourced user config.    (/etc/nufetch.conf)"
- 
--    elif [[ -f "${XDG_CONFIG_HOME}/neofetch/config" ]]; then
--        source "${XDG_CONFIG_HOME}/neofetch/config"
--        err "Config: Sourced user config.    (${XDG_CONFIG_HOME}/neofetch/config)"
-+    elif [[ -f "/etc/nufetch" ]]; then
-+        source "/etc/nufetch"
-+        err "Config: Sourced user config.    (/etc/nufetch)"
- 
-     elif [[ -z "$no_config" ]]; then
--        config_file="${XDG_CONFIG_HOME}/neofetch/config.conf"
-+        config_file="/etc/nufetch.conf"
- 
-         # The config file doesn't exist, create it.
-         mkdir -p "${XDG_CONFIG_HOME}/neofetch/"
