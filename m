From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cockroachdb: rename from cockroachdb-bin, set meta.sourceProvenance
Date: Mon, 26 Aug 2024 12:06:45 +0000
Message-ID: <337456.patch.b711581edfa5@nixpkgs.nixlore.dev>
In-Reply-To: <337456@nixpkgs.nixlore.dev>
References: <337456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337456/commits/b711581edfa5ec9337e81ee7a73bd2179889fb17
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is no longer a from source build package, so we can reduce the
attr.
---
 .../sql/cockroachdb/cockroachdb-bin.nix       | 50 ------------------
 pkgs/servers/sql/cockroachdb/default.nix      | 51 +++++++++++++++++++
 pkgs/top-level/aliases.nix                    |  2 +-
 pkgs/top-level/all-packages.nix               |  2 +-
 4 files changed, 53 insertions(+), 52 deletions(-)
 delete mode 100644 pkgs/servers/sql/cockroachdb/cockroachdb-bin.nix
 create mode 100644 pkgs/servers/sql/cockroachdb/default.nix

diff --git a/pkgs/servers/sql/cockroachdb/cockroachdb-bin.nix b/pkgs/servers/sql/cockroachdb/cockroachdb-bin.nix
deleted file mode 100644
index ef7eaaa080f9..000000000000
--- a/pkgs/servers/sql/cockroachdb/cockroachdb-bin.nix
+++ /dev/null
@@ -1,50 +0,0 @@
-{ lib
-, stdenv
-, fetchzip
-, buildFHSEnv
-}:
-
-let
-  version = "23.1.14";
-  pname = "cockroachdb";
-
-  # For several reasons building cockroach from source has become
-  # nearly impossible. See https://github.com/NixOS/nixpkgs/pull/152626
-  # Therefore we use the pre-build release binary and wrap it with buildFHSUserEnv to
-  # work on nix.
-  # You can generate the hashes with
-  # nix flake prefetch <url>
-  srcs = {
-    aarch64-linux = fetchzip {
-      url = "https://binaries.cockroachdb.com/cockroach-v${version}.linux-arm64.tgz";
-      hash = "sha256-cwczzmSKKQs/DN6WZ/FF6nJC82Pu47akeDqWdBMgdz0=";
-    };
-    x86_64-linux = fetchzip {
-      url = "https://binaries.cockroachdb.com/cockroach-v${version}.linux-amd64.tgz";
-      hash = "sha256-goCBE+zv9KArdoMsI48rlISurUM0bL/l1OEYWQKqzv0=";
-    };
-  };
-  src = srcs.${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
-
-in
-buildFHSEnv {
-  inherit pname version;
-
-  runScript = "${src}/cockroach";
-
-  extraInstallCommands = ''
-    cp -P $out/bin/cockroachdb $out/bin/cockroach
-  '';
-
-  meta = with lib; {
-    homepage = "https://www.cockroachlabs.com";
-    description = "Scalable, survivable, strongly-consistent SQL database";
-    license = with licenses; [
-      bsl11
-      mit
-      cockroachdb-community-license
-    ];
-    platforms = [ "aarch64-linux" "x86_64-linux" ];
-    maintainers = with maintainers; [ rushmorem thoughtpolice ];
-  };
-}
diff --git a/pkgs/servers/sql/cockroachdb/default.nix b/pkgs/servers/sql/cockroachdb/default.nix
new file mode 100644
index 000000000000..c155e0aa076e
--- /dev/null
+++ b/pkgs/servers/sql/cockroachdb/default.nix
@@ -0,0 +1,51 @@
+{ lib
+, stdenv
+, fetchzip
+, buildFHSEnv
+}:
+
+let
+  version = "23.1.14";
+  pname = "cockroachdb";
+
+  # For several reasons building cockroach from source has become
+  # nearly impossible. See https://github.com/NixOS/nixpkgs/pull/152626
+  # Therefore we use the pre-build release binary and wrap it with buildFHSUserEnv to
+  # work on nix.
+  # You can generate the hashes with
+  # nix flake prefetch <url>
+  srcs = {
+    aarch64-linux = fetchzip {
+      url = "https://binaries.cockroachdb.com/cockroach-v${version}.linux-arm64.tgz";
+      hash = "sha256-cwczzmSKKQs/DN6WZ/FF6nJC82Pu47akeDqWdBMgdz0=";
+    };
+    x86_64-linux = fetchzip {
+      url = "https://binaries.cockroachdb.com/cockroach-v${version}.linux-amd64.tgz";
+      hash = "sha256-goCBE+zv9KArdoMsI48rlISurUM0bL/l1OEYWQKqzv0=";
+    };
+  };
+  src = srcs.${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
+
+in
+buildFHSEnv {
+  inherit pname version;
+
+  runScript = "${src}/cockroach";
+
+  extraInstallCommands = ''
+    cp -P $out/bin/cockroachdb $out/bin/cockroach
+  '';
+
+  meta = with lib; {
+    homepage = "https://www.cockroachlabs.com";
+    description = "Scalable, survivable, strongly-consistent SQL database";
+    license = with licenses; [
+      bsl11
+      mit
+      cockroachdb-community-license
+    ];
+    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
+    platforms = [ "aarch64-linux" "x86_64-linux" ];
+    maintainers = with maintainers; [ rushmorem thoughtpolice ];
+  };
+}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 42922aa6f19c..342227577fe9 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -258,7 +258,7 @@ mapAliases ({
   claws-mail-gtk3 = claws-mail; # Added 2021-07-10
   clucene_core_1 = throw "'clucene_core_1' has been renamed to/replaced by 'clucene_core'"; # Added 2023-12-09
   cntk = throw "'cntk' has been removed from nixpkgs, as it was broken and unmaintained"; # Added 2023-10-09
-  cockroachdb = throw "'cockroachdb' has been removed as it was outdated and unmaintained. Use 'cockroachdb-bin' instead"; # 2024-03-15
+  cockroachdb-bin = cockroachdb; # 2024-03-15
   codimd = hedgedoc; # Added 2020-11-29
   inherit (libsForQt5.mauiPackages) communicator; # added 2022-05-17
   compton = throw "'compton' has been renamed to/replaced by 'picom'"; # Converted to throw 2023-09-10
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ed9d4fbf23c9..a4b1adca4dab 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -26132,7 +26132,7 @@ with pkgs;
 
   cpustat = callPackage ../os-specific/linux/cpustat { };
 
-  cockroachdb-bin = callPackage ../servers/sql/cockroachdb/cockroachdb-bin.nix { };
+  cockroachdb = callPackage ../servers/sql/cockroachdb { };
 
   coconutbattery = callPackage ../os-specific/darwin/coconutbattery { };
 
