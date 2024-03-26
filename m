From: "t-monaghan" <tom.monaghan@cultureamp.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] aerospace: init at 0.9.0-beta
Date: Tue, 26 Mar 2024 05:39:31 +0000
Message-ID: <299099.patch.ed101dcd4f14@nixpkgs.nixlore.dev>
In-Reply-To: <299099@nixpkgs.nixlore.dev>
References: <299099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299099/commits/ed101dcd4f14b10c044a6c7b2442da3800d2be05
X-GitHub-Login: t-monaghan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ae/aerospace/package.nix         | 33 +++++++++++++++++++
 .../ae/aerospace/test-can-print-version.nix   | 18 ++++++++++
 2 files changed, 51 insertions(+)
 create mode 100644 pkgs/by-name/ae/aerospace/package.nix
 create mode 100644 pkgs/by-name/ae/aerospace/test-can-print-version.nix

diff --git a/pkgs/by-name/ae/aerospace/package.nix b/pkgs/by-name/ae/aerospace/package.nix
new file mode 100644
index 000000000000..6f67a105bb6f
--- /dev/null
+++ b/pkgs/by-name/ae/aerospace/package.nix
@@ -0,0 +1,33 @@
+{ stdenv, fetchzip, lib, callPackage }:
+
+let
+  pname = "aerospace";
+  # Version must be a literal string as package has a capital letter in it
+  # whilst nixpkgs forbids capitals in version names
+  ghReleaseVersion = "0.9.0-Beta";
+  version = lib.strings.toLower ghReleaseVersion;
+  meta = with lib; {
+    license = licenses.mit;
+    mainProgram = "aerospace";
+    homepage = "https://github.com/nikitabobko/AeroSpace";
+    description = "An i3-like tiling window manager for macOS";
+    platforms = [ "aarch64-darwin" ];
+    maintainers = with maintainers; [ t-monaghan ];
+    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
+  };
+in
+stdenv.mkDerivation {
+  inherit pname version meta;
+
+  src = fetchzip {
+    url = "https://github.com/nikitabobko/aerospace/releases/download/v${ghReleaseVersion}/AeroSpace-v${ghReleaseVersion}.zip";
+    hash = "sha256-UVNMjKPMUDuSKPMtLLBb3Lqu5Xocp9X99i+tPjktdbA=";
+  };
+
+  unpackPhase = ''
+    ls -lah $src/
+    cp -r $src/ $out/
+  '';
+
+  passthru.tests.can-print-version = callPackage ./test-can-print-version.nix { };
+}
diff --git a/pkgs/by-name/ae/aerospace/test-can-print-version.nix b/pkgs/by-name/ae/aerospace/test-can-print-version.nix
new file mode 100644
index 000000000000..c9d62c30c6de
--- /dev/null
+++ b/pkgs/by-name/ae/aerospace/test-can-print-version.nix
@@ -0,0 +1,18 @@
+{ runCommand, aerospace }:
+
+
+let
+  inherit (aerospace) pname version;
+in
+
+runCommand "${pname}-tests" { meta.timeout = 60; }
+  ''
+    # tr is required as the version has a capital in Beta as of 0.9.0-Beta
+    # whilst nix packages must not have capitals in version names
+    if [[ `${aerospace}/bin/${pname} --version | tr '[:upper:]' '[:lower:]'` != *"${version}"*  ]]; then
+      echo "Error: program version does not match package version"
+      exit 1
+    fi
+    ${aerospace}/bin/aerospace --version >/dev/null
+    touch $out
+  ''
