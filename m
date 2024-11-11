From: "Davis Schirmer" <git@djds.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] unifi: Move package to pkgs/by-name/un/unifi
Date: Mon, 11 Nov 2024 01:39:56 +0000
Message-ID: <355103.patch.0fcf5c1a61eb@nixpkgs.nixlore.dev>
In-Reply-To: <355103@nixpkgs.nixlore.dev>
References: <355103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355103/commits/0fcf5c1a61eb483502e55bbd83a1c428f43a6832
X-GitHub-Login: djds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/unifi/package.nix | 53 +++++++++++++++++++++++++++++++
 pkgs/servers/unifi/default.nix    | 53 -------------------------------
 2 files changed, 53 insertions(+), 53 deletions(-)
 create mode 100644 pkgs/by-name/un/unifi/package.nix
 delete mode 100644 pkgs/servers/unifi/default.nix

diff --git a/pkgs/by-name/un/unifi/package.nix b/pkgs/by-name/un/unifi/package.nix
new file mode 100644
index 000000000000..14ff55384314
--- /dev/null
+++ b/pkgs/by-name/un/unifi/package.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  stdenv,
+  dpkg,
+  fetchurl,
+  nixosTests,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "unifi-controller";
+  version = "8.6.9";
+
+  # see https://community.ui.com/releases / https://www.ui.com/download/unifi
+  src = fetchurl {
+    url = "https://dl.ui.com/unifi/${version}/unifi_sysvinit_all.deb";
+    sha256 = "sha256-004ZJEoj23FyFEBznqrpPzQ9E6DYpD7gBxa3ewSunIo=";
+  };
+
+  nativeBuildInputs = [ dpkg ];
+
+  unpackPhase = ''
+    runHook preUnpack
+    dpkg-deb -x $src ./
+    runHook postUnpack
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out
+    cd ./usr/lib/unifi
+    cp -ar dl lib webapps $out
+
+    runHook postInstall
+  '';
+
+  passthru.tests = {
+    unifi = nixosTests.unifi;
+  };
+
+  meta = with lib; {
+    homepage = "http://www.ubnt.com/";
+    description = "Controller for Ubiquiti UniFi access points";
+    sourceProvenance = with sourceTypes; [ binaryBytecode ];
+    license = licenses.unfree;
+    platforms = platforms.unix;
+    maintainers = with maintainers; [
+      globin
+      patryk27
+    ];
+    knownVulnerabilities = [ ];
+  };
+}
diff --git a/pkgs/servers/unifi/default.nix b/pkgs/servers/unifi/default.nix
deleted file mode 100644
index 14ff55384314..000000000000
--- a/pkgs/servers/unifi/default.nix
+++ /dev/null
@@ -1,53 +0,0 @@
-{
-  lib,
-  stdenv,
-  dpkg,
-  fetchurl,
-  nixosTests,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "unifi-controller";
-  version = "8.6.9";
-
-  # see https://community.ui.com/releases / https://www.ui.com/download/unifi
-  src = fetchurl {
-    url = "https://dl.ui.com/unifi/${version}/unifi_sysvinit_all.deb";
-    sha256 = "sha256-004ZJEoj23FyFEBznqrpPzQ9E6DYpD7gBxa3ewSunIo=";
-  };
-
-  nativeBuildInputs = [ dpkg ];
-
-  unpackPhase = ''
-    runHook preUnpack
-    dpkg-deb -x $src ./
-    runHook postUnpack
-  '';
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out
-    cd ./usr/lib/unifi
-    cp -ar dl lib webapps $out
-
-    runHook postInstall
-  '';
-
-  passthru.tests = {
-    unifi = nixosTests.unifi;
-  };
-
-  meta = with lib; {
-    homepage = "http://www.ubnt.com/";
-    description = "Controller for Ubiquiti UniFi access points";
-    sourceProvenance = with sourceTypes; [ binaryBytecode ];
-    license = licenses.unfree;
-    platforms = platforms.unix;
-    maintainers = with maintainers; [
-      globin
-      patryk27
-    ];
-    knownVulnerabilities = [ ];
-  };
-}
