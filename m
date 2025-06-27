From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] adguardhome: migrate to by-name
Date: Fri, 27 Jun 2025 13:09:43 +0000
Message-ID: <420525.patch.3a91a993ffcf@nixpkgs.nixlore.dev>
In-Reply-To: <420525@nixpkgs.nixlore.dev>
References: <420525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420525/commits/3a91a993ffcf2b258ad388140de44d8d52e890e0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ad/adguardhome/package.nix | 67 +++++++++++++++++++++++++
 pkgs/by-name/ad/adguardhome/update.sh   | 22 ++++++++
 pkgs/servers/adguardhome/default.nix    | 67 -------------------------
 pkgs/servers/adguardhome/update.sh      | 22 --------
 pkgs/top-level/all-packages.nix         |  2 -
 5 files changed, 89 insertions(+), 91 deletions(-)
 create mode 100644 pkgs/by-name/ad/adguardhome/package.nix
 create mode 100755 pkgs/by-name/ad/adguardhome/update.sh
 delete mode 100644 pkgs/servers/adguardhome/default.nix
 delete mode 100755 pkgs/servers/adguardhome/update.sh

diff --git a/pkgs/by-name/ad/adguardhome/package.nix b/pkgs/by-name/ad/adguardhome/package.nix
new file mode 100644
index 000000000000..3b2db9ab6b80
--- /dev/null
+++ b/pkgs/by-name/ad/adguardhome/package.nix
@@ -0,0 +1,67 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildGoModule,
+  buildNpmPackage,
+  nixosTests,
+  testers,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "adguardhome";
+  version = "0.107.63";
+  src = fetchFromGitHub {
+    owner = "AdguardTeam";
+    repo = "AdGuardHome";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-yu+rw1is5Egs1O2mww8MGe48Cl74j7RULm4FB2JhQN4=";
+  };
+
+  vendorHash = "sha256-9w2P3kNSf8I6tGq3K0ULoV+qeq3rUzrevDC+mktfsis=";
+
+  dashboard = buildNpmPackage {
+    inherit (finalAttrs) src;
+    name = "dashboard";
+    postPatch = ''
+      cd client
+    '';
+    npmDepsHash = "sha256-s7TJvGyk05HkAOgjYmozvIQ3l2zYUhWrGRJrWdp9ZJQ=";
+    npmBuildScript = "build-prod";
+    postBuild = ''
+      mkdir -p $out/build/
+      cp -r ../build/static/ $out/build/
+    '';
+  };
+
+  preBuild = ''
+    cp -r ${finalAttrs.dashboard}/build/static build
+  '';
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/AdguardTeam/AdGuardHome/internal/version.version=${finalAttrs.version}"
+  ];
+
+  passthru = {
+    updateScript = ./update.sh;
+    schema_version = 29;
+    tests.adguardhome = nixosTests.adguardhome;
+    tests.version = testers.testVersion {
+      package = finalAttrs.finalPackage;
+    };
+  };
+
+  meta = {
+    homepage = "https://github.com/AdguardTeam/AdGuardHome";
+    description = "Network-wide ads & trackers blocking DNS server";
+    maintainers = with lib.maintainers; [
+      numkem
+      iagoq
+      rhoriguchi
+      baksa
+    ];
+    license = lib.licenses.gpl3Only;
+    mainProgram = "AdGuardHome";
+  };
+})
diff --git a/pkgs/by-name/ad/adguardhome/update.sh b/pkgs/by-name/ad/adguardhome/update.sh
new file mode 100755
index 000000000000..7839d18d2cb7
--- /dev/null
+++ b/pkgs/by-name/ad/adguardhome/update.sh
@@ -0,0 +1,22 @@
+#! /usr/bin/env nix-shell
+#! nix-shell -i bash -p curl gnugrep jq nix-prefetch nix-update
+
+# This file is based on /pkgs/servers/gotify/update.sh
+
+set -euo pipefail
+
+dirname="$(dirname "$0")"
+
+latest_release=$(curl --silent https://api.github.com/repos/AdguardTeam/AdGuardHome/releases/latest)
+version=$(jq -r '.tag_name' <<<"$latest_release")
+
+echo "got version $version"
+
+schema_version=$(curl --silent "https://raw.githubusercontent.com/AdguardTeam/AdGuardHome/${version}/internal/configmigrate/configmigrate.go" \
+    | grep -Po '(?<=const LastSchemaVersion uint = )[[:digit:]]+$')
+
+echo "got schema_version $schema_version"
+
+nix-update --subpackage dashboard adguardhome --version $version
+
+sed -i -r -e "s/schema_version\s*?=\s*?.*?;/schema_version = ${schema_version};/" "$dirname/default.nix"
diff --git a/pkgs/servers/adguardhome/default.nix b/pkgs/servers/adguardhome/default.nix
deleted file mode 100644
index 3b2db9ab6b80..000000000000
--- a/pkgs/servers/adguardhome/default.nix
+++ /dev/null
@@ -1,67 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  buildGoModule,
-  buildNpmPackage,
-  nixosTests,
-  testers,
-}:
-
-buildGoModule (finalAttrs: {
-  pname = "adguardhome";
-  version = "0.107.63";
-  src = fetchFromGitHub {
-    owner = "AdguardTeam";
-    repo = "AdGuardHome";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-yu+rw1is5Egs1O2mww8MGe48Cl74j7RULm4FB2JhQN4=";
-  };
-
-  vendorHash = "sha256-9w2P3kNSf8I6tGq3K0ULoV+qeq3rUzrevDC+mktfsis=";
-
-  dashboard = buildNpmPackage {
-    inherit (finalAttrs) src;
-    name = "dashboard";
-    postPatch = ''
-      cd client
-    '';
-    npmDepsHash = "sha256-s7TJvGyk05HkAOgjYmozvIQ3l2zYUhWrGRJrWdp9ZJQ=";
-    npmBuildScript = "build-prod";
-    postBuild = ''
-      mkdir -p $out/build/
-      cp -r ../build/static/ $out/build/
-    '';
-  };
-
-  preBuild = ''
-    cp -r ${finalAttrs.dashboard}/build/static build
-  '';
-
-  ldflags = [
-    "-s"
-    "-w"
-    "-X github.com/AdguardTeam/AdGuardHome/internal/version.version=${finalAttrs.version}"
-  ];
-
-  passthru = {
-    updateScript = ./update.sh;
-    schema_version = 29;
-    tests.adguardhome = nixosTests.adguardhome;
-    tests.version = testers.testVersion {
-      package = finalAttrs.finalPackage;
-    };
-  };
-
-  meta = {
-    homepage = "https://github.com/AdguardTeam/AdGuardHome";
-    description = "Network-wide ads & trackers blocking DNS server";
-    maintainers = with lib.maintainers; [
-      numkem
-      iagoq
-      rhoriguchi
-      baksa
-    ];
-    license = lib.licenses.gpl3Only;
-    mainProgram = "AdGuardHome";
-  };
-})
diff --git a/pkgs/servers/adguardhome/update.sh b/pkgs/servers/adguardhome/update.sh
deleted file mode 100755
index 7839d18d2cb7..000000000000
--- a/pkgs/servers/adguardhome/update.sh
+++ /dev/null
@@ -1,22 +0,0 @@
-#! /usr/bin/env nix-shell
-#! nix-shell -i bash -p curl gnugrep jq nix-prefetch nix-update
-
-# This file is based on /pkgs/servers/gotify/update.sh
-
-set -euo pipefail
-
-dirname="$(dirname "$0")"
-
-latest_release=$(curl --silent https://api.github.com/repos/AdguardTeam/AdGuardHome/releases/latest)
-version=$(jq -r '.tag_name' <<<"$latest_release")
-
-echo "got version $version"
-
-schema_version=$(curl --silent "https://raw.githubusercontent.com/AdguardTeam/AdGuardHome/${version}/internal/configmigrate/configmigrate.go" \
-    | grep -Po '(?<=const LastSchemaVersion uint = )[[:digit:]]+$')
-
-echo "got schema_version $schema_version"
-
-nix-update --subpackage dashboard adguardhome --version $version
-
-sed -i -r -e "s/schema_version\s*?=\s*?.*?;/schema_version = ${schema_version};/" "$dirname/default.nix"
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2c3f49361d7b..a106a04f2bb9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10099,8 +10099,6 @@ with pkgs;
 
   ### SERVERS
 
-  adguardhome = callPackage ../servers/adguardhome { };
-
   alerta = callPackage ../servers/monitoring/alerta/client.nix { };
 
   alerta-server = callPackage ../servers/monitoring/alerta { };
