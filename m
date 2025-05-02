From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rl_json: move to tclPackages.rl_json
Date: Fri, 02 May 2025 22:08:19 +0000
Message-ID: <403760.patch.d5087eb53bb7@nixpkgs.nixlore.dev>
In-Reply-To: <403760@nixpkgs.nixlore.dev>
References: <403760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403760/commits/d5087eb53bb755487b5ff57c425e7c42cad9f521
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rl/rl_json/package.nix           | 47 -------------------
 .../by-name/rl/rl_json/package.nix            | 47 +++++++++++++++++++
 pkgs/top-level/aliases.nix                    |  1 +
 3 files changed, 48 insertions(+), 47 deletions(-)
 delete mode 100644 pkgs/by-name/rl/rl_json/package.nix
 create mode 100644 pkgs/development/tcl-modules/by-name/rl/rl_json/package.nix

diff --git a/pkgs/by-name/rl/rl_json/package.nix b/pkgs/by-name/rl/rl_json/package.nix
deleted file mode 100644
index 7a10f70c8d5d..000000000000
--- a/pkgs/by-name/rl/rl_json/package.nix
+++ /dev/null
@@ -1,47 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  autoreconfHook,
-  tcl,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "rl_json";
-  version = "0.15.2";
-
-  src = fetchFromGitHub {
-    owner = "RubyLane";
-    repo = "rl_json";
-    rev = finalAttrs.version;
-    hash = "sha256-y62N4DK80baJx7tQ562ZWOEpKcDldKS1pEwR7NpzuZQ=";
-    fetchSubmodules = true;
-  };
-
-  nativeBuildInputs = [
-    autoreconfHook
-    tcl.tclPackageHook
-  ];
-
-  configureFlags = [
-    "--with-tcl=${tcl}/lib"
-    "--libdir=${placeholder "out"}/lib"
-    "--includedir=${placeholder "out"}/include"
-    "--datarootdir=${placeholder "out"}/share"
-  ];
-
-  meta = {
-    homepage = "https://github.com/RubyLane/rl_json";
-    description = "Tcl extension for fast json manipulation";
-    license = lib.licenses.tcltk;
-    longDescription = ''
-      Extends Tcl with a json value type and a command to manipulate json values
-      directly. Similar in spirit to how the dict command manipulates dictionary
-      values, and comparable in speed.
-    '';
-    maintainers = with lib.maintainers; [ fgaz ];
-    platforms = tcl.meta.platforms;
-    # From version 0.15.1: 'endian.h' file not found
-    broken = stdenv.hostPlatform.isDarwin;
-  };
-})
diff --git a/pkgs/development/tcl-modules/by-name/rl/rl_json/package.nix b/pkgs/development/tcl-modules/by-name/rl/rl_json/package.nix
new file mode 100644
index 000000000000..7a10f70c8d5d
--- /dev/null
+++ b/pkgs/development/tcl-modules/by-name/rl/rl_json/package.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  autoreconfHook,
+  tcl,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "rl_json";
+  version = "0.15.2";
+
+  src = fetchFromGitHub {
+    owner = "RubyLane";
+    repo = "rl_json";
+    rev = finalAttrs.version;
+    hash = "sha256-y62N4DK80baJx7tQ562ZWOEpKcDldKS1pEwR7NpzuZQ=";
+    fetchSubmodules = true;
+  };
+
+  nativeBuildInputs = [
+    autoreconfHook
+    tcl.tclPackageHook
+  ];
+
+  configureFlags = [
+    "--with-tcl=${tcl}/lib"
+    "--libdir=${placeholder "out"}/lib"
+    "--includedir=${placeholder "out"}/include"
+    "--datarootdir=${placeholder "out"}/share"
+  ];
+
+  meta = {
+    homepage = "https://github.com/RubyLane/rl_json";
+    description = "Tcl extension for fast json manipulation";
+    license = lib.licenses.tcltk;
+    longDescription = ''
+      Extends Tcl with a json value type and a command to manipulate json values
+      directly. Similar in spirit to how the dict command manipulates dictionary
+      values, and comparable in speed.
+    '';
+    maintainers = with lib.maintainers; [ fgaz ];
+    platforms = tcl.meta.platforms;
+    # From version 0.15.1: 'endian.h' file not found
+    broken = stdenv.hostPlatform.isDarwin;
+  };
+})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index cd471fdb0bcc..f6eef4f7e06b 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1579,6 +1579,7 @@ mapAliases {
   rippled = throw "rippled has been removed as it was broken and had not been updated since 2022"; # Added 2024-11-25
   rippled-validator-keys-tool = throw "rippled-validator-keys-tool has been removed as it was broken and had not been updated since 2022"; # Added 2024-11-25
   rke2_testing = throw "'rke2_testing' has been removed from nixpkgs as the RKE2 testing channel no longer serves releases"; # Added 2025-06-02
+  rl_json = tclPackages.rl_json; # Added 2025-05-03
   rockbox_utility = rockbox-utility; # Added 2022-03-17
   rnix-hashes = throw "'rnix-hashes' has been removed due to lack of upstream maintenance"; # Added 2025-01-25
   rpiboot-unstable = throw "'rpiboot-unstable' has been renamed to/replaced by 'rpiboot'"; # Converted to throw 2024-10-17
