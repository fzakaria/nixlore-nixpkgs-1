From: =?utf-8?q?Fabian_M=C3=B6ller?= <fabianm88@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] breitbandmessung: move to by-name
Date: Tue, 01 Jul 2025 11:12:49 +0000
Message-ID: <421469.patch.f5b3ffedff5c@nixpkgs.nixlore.dev>
In-Reply-To: <421469@nixpkgs.nixlore.dev>
References: <421469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421469/commits/f5b3ffedff5cbb0be2fd59d717955d377b337204
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3ab69d3e6306b2bf58c380026864be130a333619)
---
 .../networking/breitbandmessung/default.nix   |  99 -----------------
 .../networking/breitbandmessung/sources.nix   |  11 --
 .../networking/breitbandmessung/update.sh     |  29 -----
 pkgs/by-name/br/breitbandmessung/package.nix  | 101 ++++++++++++++++++
 pkgs/by-name/br/breitbandmessung/sources.nix  |  11 ++
 pkgs/by-name/br/breitbandmessung/update.sh    |  29 +++++
 pkgs/top-level/all-packages.nix               |   4 -
 7 files changed, 141 insertions(+), 143 deletions(-)
 delete mode 100644 pkgs/applications/networking/breitbandmessung/default.nix
 delete mode 100644 pkgs/applications/networking/breitbandmessung/sources.nix
 delete mode 100755 pkgs/applications/networking/breitbandmessung/update.sh
 create mode 100644 pkgs/by-name/br/breitbandmessung/package.nix
 create mode 100644 pkgs/by-name/br/breitbandmessung/sources.nix
 create mode 100755 pkgs/by-name/br/breitbandmessung/update.sh

diff --git a/pkgs/applications/networking/breitbandmessung/default.nix b/pkgs/applications/networking/breitbandmessung/default.nix
deleted file mode 100644
index 56315779dd11..000000000000
--- a/pkgs/applications/networking/breitbandmessung/default.nix
+++ /dev/null
@@ -1,99 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  asar,
-  dpkg,
-  electron,
-  makeWrapper,
-  nixosTests,
-  undmg,
-}:
-
-let
-  inherit (stdenv.hostPlatform) system;
-
-  sources = import ./sources.nix;
-
-  systemArgs =
-    rec {
-      x86_64-linux = {
-        src = fetchurl sources.x86_64-linux;
-
-        nativeBuildInputs = [
-          asar
-          dpkg
-          makeWrapper
-        ];
-
-        installPhase = ''
-          mkdir -p $out/bin
-          mv usr/share $out/share
-          mkdir -p $out/share/breitbandmessung/resources
-
-          asar e opt/Breitbandmessung/resources/app.asar $out/share/breitbandmessung/resources
-
-          # At first start, the program checks for supported operating systems by using the `bizzby-lsb-release`
-          # module and only runs when it finds Debian/Ubuntu. So we present us as Debian and make it happy.
-          cat <<EOF > $out/share/breitbandmessung/resources/node_modules/bizzby-lsb-release/lib/lsb-release.js
-          module.exports = function release() {
-            return {
-              distributorID: "Debian",
-              description: "Debian GNU/Linux 10 (buster)",
-              release: "10",
-              codename: "buster"
-            }
-          }
-          EOF
-
-          makeWrapper ${electron}/bin/electron $out/bin/breitbandmessung \
-            --add-flags $out/share/breitbandmessung/resources/build/electron.js
-
-          # Fix the desktop link
-          substituteInPlace $out/share/applications/breitbandmessung.desktop \
-            --replace /opt/Breitbandmessung $out/bin
-        '';
-      };
-
-      x86_64-darwin = {
-        src = fetchurl sources.x86_64-darwin;
-
-        nativeBuildInputs = [ undmg ];
-
-        installPhase = ''
-          runHook preInstall
-          mkdir -p $out/Applications/Breitbandmessung.app
-          cp -R . $out/Applications/Breitbandmessung.app
-          runHook postInstall
-        '';
-      };
-
-      aarch64-darwin = x86_64-darwin;
-    }
-    .${system} or {
-      src = throw "Unsupported system: ${system}";
-    };
-in
-stdenv.mkDerivation (
-  {
-    pname = "breitbandmessung";
-    inherit (sources) version;
-
-    passthru.tests = { inherit (nixosTests) breitbandmessung; };
-    passthru.updateScript = ./update.sh;
-
-    meta = with lib; {
-      description = "Broadband internet speed test app from the german Bundesnetzagentur";
-      homepage = "https://www.breitbandmessung.de";
-      license = licenses.unfree;
-      sourceProvenance = with sourceTypes; [ binaryNativeCode ];
-      maintainers = with maintainers; [ b4dm4n ];
-      platforms = [
-        "x86_64-linux"
-        "x86_64-darwin"
-        "aarch64-darwin"
-      ];
-    };
-  }
-  // systemArgs
-)
diff --git a/pkgs/applications/networking/breitbandmessung/sources.nix b/pkgs/applications/networking/breitbandmessung/sources.nix
deleted file mode 100644
index c93d42c237ae..000000000000
--- a/pkgs/applications/networking/breitbandmessung/sources.nix
+++ /dev/null
@@ -1,11 +0,0 @@
-{
-  version = "3.8.0";
-  x86_64-linux = {
-    url = "https://download.breitbandmessung.de/bbm/Breitbandmessung-3.8.0-linux.deb";
-    sha256 = "sha256-0smSLq8PAwEWK9yf4GeUjXcKlKVRoqfb+qd8w3ppQqA=";
-  };
-  x86_64-darwin = {
-    url = "https://download.breitbandmessung.de/bbm/Breitbandmessung-3.8.0-mac.dmg";
-    sha256 = "sha256-lysO25oDNDs86Es2VO3XSafVpZU5mcKAZXEdkn0AHig=";
-  };
-}
diff --git a/pkgs/applications/networking/breitbandmessung/update.sh b/pkgs/applications/networking/breitbandmessung/update.sh
deleted file mode 100755
index da982adf933b..000000000000
--- a/pkgs/applications/networking/breitbandmessung/update.sh
+++ /dev/null
@@ -1,29 +0,0 @@
-#!/usr/bin/env nix-shell
-#!nix-shell -i bash -p curl jq nix ripgrep
-
-set -xeu -o pipefail
-
-PACKAGE_DIR="$(realpath "$(dirname "$0")")"
-
-current="$(nix eval -f "$PACKAGE_DIR/sources.nix" --raw version || :)"
-latest="$(curl -sS https://breitbandmessung.de/desktop-app | \
-  rg '.*Aktuelle Version der Desktop-App lautet:\s*([.0-9]+).*' -r '$1')"
-
-if [[ $current != $latest ]]; then
-  linux_hash="$(nix store prefetch-file --json https://download.breitbandmessung.de/bbm/Breitbandmessung-${latest}-linux.deb | jq -r .hash)"
-  darwin_hash="$(nix store prefetch-file --json https://download.breitbandmessung.de/bbm/Breitbandmessung-${latest}-mac.dmg | jq -r .hash)"
-
-  cat <<EOF >"$PACKAGE_DIR/sources.nix"
-{
-  version = "${latest}";
-  x86_64-linux = {
-    url = "https://download.breitbandmessung.de/bbm/Breitbandmessung-${latest}-linux.deb";
-    sha256 = "${linux_hash}";
-  };
-  x86_64-darwin = {
-    url = "https://download.breitbandmessung.de/bbm/Breitbandmessung-${latest}-mac.dmg";
-    sha256 = "${darwin_hash}";
-  };
-}
-EOF
-fi
diff --git a/pkgs/by-name/br/breitbandmessung/package.nix b/pkgs/by-name/br/breitbandmessung/package.nix
new file mode 100644
index 000000000000..56d020e0d00a
--- /dev/null
+++ b/pkgs/by-name/br/breitbandmessung/package.nix
@@ -0,0 +1,101 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  asar,
+  dpkg,
+  electron_34,
+  makeWrapper,
+  nixosTests,
+  undmg,
+}:
+
+let
+  inherit (stdenv.hostPlatform) system;
+
+  electron = electron_34;
+
+  sources = import ./sources.nix;
+
+  systemArgs =
+    rec {
+      x86_64-linux = {
+        src = fetchurl sources.x86_64-linux;
+
+        nativeBuildInputs = [
+          asar
+          dpkg
+          makeWrapper
+        ];
+
+        installPhase = ''
+          mkdir -p $out/bin
+          mv usr/share $out/share
+          mkdir -p $out/share/breitbandmessung/resources
+
+          asar e opt/Breitbandmessung/resources/app.asar $out/share/breitbandmessung/resources
+
+          # At first start, the program checks for supported operating systems by using the `bizzby-lsb-release`
+          # module and only runs when it finds Debian/Ubuntu. So we present us as Debian and make it happy.
+          cat <<EOF > $out/share/breitbandmessung/resources/node_modules/bizzby-lsb-release/lib/lsb-release.js
+          module.exports = function release() {
+            return {
+              distributorID: "Debian",
+              description: "Debian GNU/Linux 10 (buster)",
+              release: "10",
+              codename: "buster"
+            }
+          }
+          EOF
+
+          makeWrapper ${electron}/bin/electron $out/bin/breitbandmessung \
+            --add-flags $out/share/breitbandmessung/resources/build/electron.js
+
+          # Fix the desktop link
+          substituteInPlace $out/share/applications/breitbandmessung.desktop \
+            --replace /opt/Breitbandmessung $out/bin
+        '';
+      };
+
+      x86_64-darwin = {
+        src = fetchurl sources.x86_64-darwin;
+
+        nativeBuildInputs = [ undmg ];
+
+        installPhase = ''
+          runHook preInstall
+          mkdir -p $out/Applications/Breitbandmessung.app
+          cp -R . $out/Applications/Breitbandmessung.app
+          runHook postInstall
+        '';
+      };
+
+      aarch64-darwin = x86_64-darwin;
+    }
+    .${system} or {
+      src = throw "Unsupported system: ${system}";
+    };
+in
+stdenv.mkDerivation (
+  {
+    pname = "breitbandmessung";
+    inherit (sources) version;
+
+    passthru.tests = { inherit (nixosTests) breitbandmessung; };
+    passthru.updateScript = ./update.sh;
+
+    meta = with lib; {
+      description = "Broadband internet speed test app from the german Bundesnetzagentur";
+      homepage = "https://www.breitbandmessung.de";
+      license = licenses.unfree;
+      sourceProvenance = with sourceTypes; [ binaryNativeCode ];
+      maintainers = with maintainers; [ b4dm4n ];
+      platforms = [
+        "x86_64-linux"
+        "x86_64-darwin"
+        "aarch64-darwin"
+      ];
+    };
+  }
+  // systemArgs
+)
diff --git a/pkgs/by-name/br/breitbandmessung/sources.nix b/pkgs/by-name/br/breitbandmessung/sources.nix
new file mode 100644
index 000000000000..c93d42c237ae
--- /dev/null
+++ b/pkgs/by-name/br/breitbandmessung/sources.nix
@@ -0,0 +1,11 @@
+{
+  version = "3.8.0";
+  x86_64-linux = {
+    url = "https://download.breitbandmessung.de/bbm/Breitbandmessung-3.8.0-linux.deb";
+    sha256 = "sha256-0smSLq8PAwEWK9yf4GeUjXcKlKVRoqfb+qd8w3ppQqA=";
+  };
+  x86_64-darwin = {
+    url = "https://download.breitbandmessung.de/bbm/Breitbandmessung-3.8.0-mac.dmg";
+    sha256 = "sha256-lysO25oDNDs86Es2VO3XSafVpZU5mcKAZXEdkn0AHig=";
+  };
+}
diff --git a/pkgs/by-name/br/breitbandmessung/update.sh b/pkgs/by-name/br/breitbandmessung/update.sh
new file mode 100755
index 000000000000..da982adf933b
--- /dev/null
+++ b/pkgs/by-name/br/breitbandmessung/update.sh
@@ -0,0 +1,29 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl jq nix ripgrep
+
+set -xeu -o pipefail
+
+PACKAGE_DIR="$(realpath "$(dirname "$0")")"
+
+current="$(nix eval -f "$PACKAGE_DIR/sources.nix" --raw version || :)"
+latest="$(curl -sS https://breitbandmessung.de/desktop-app | \
+  rg '.*Aktuelle Version der Desktop-App lautet:\s*([.0-9]+).*' -r '$1')"
+
+if [[ $current != $latest ]]; then
+  linux_hash="$(nix store prefetch-file --json https://download.breitbandmessung.de/bbm/Breitbandmessung-${latest}-linux.deb | jq -r .hash)"
+  darwin_hash="$(nix store prefetch-file --json https://download.breitbandmessung.de/bbm/Breitbandmessung-${latest}-mac.dmg | jq -r .hash)"
+
+  cat <<EOF >"$PACKAGE_DIR/sources.nix"
+{
+  version = "${latest}";
+  x86_64-linux = {
+    url = "https://download.breitbandmessung.de/bbm/Breitbandmessung-${latest}-linux.deb";
+    sha256 = "${linux_hash}";
+  };
+  x86_64-darwin = {
+    url = "https://download.breitbandmessung.de/bbm/Breitbandmessung-${latest}-mac.dmg";
+    sha256 = "${darwin_hash}";
+  };
+}
+EOF
+fi
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6a8250e6c635..34176c616f8e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1232,10 +1232,6 @@ with pkgs;
     stdenv = clangStdenv;
   };
 
-  breitbandmessung = callPackage ../applications/networking/breitbandmessung {
-    electron = electron_34;
-  };
-
   ### APPLICATIONS/VERSION-MANAGEMENT
 
   git = callPackage ../applications/version-management/git {
