From: "CodeRadu" <47945947+CodeRadu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] ufbt: init at 0.2.5
Date: Sat, 23 Mar 2024 13:23:43 +0000
Message-ID: <298361.patch.feb323ff61c9@nixpkgs.nixlore.dev>
In-Reply-To: <298361@nixpkgs.nixlore.dev>
References: <298361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298361/commits/feb323ff61c97b58ae637d7893a07a8df0470aa2
X-GitHub-Login: CodeRadu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/build-managers/ufbt/default.nix     | 30 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  5 ++++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/development/tools/build-managers/ufbt/default.nix

diff --git a/pkgs/development/tools/build-managers/ufbt/default.nix b/pkgs/development/tools/build-managers/ufbt/default.nix
new file mode 100644
index 000000000000..baeca64c16fb
--- /dev/null
+++ b/pkgs/development/tools/build-managers/ufbt/default.nix
@@ -0,0 +1,30 @@
+{ lib, stdenv, buildPythonPackage, fetchPypi, makeWrapper, setuptools, setuptools-git-versioning, flipperzero-toolchain }:
+
+buildPythonPackage rec {
+  pname = "ufbt";
+  version = "0.2.5";
+  format = "pyproject";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1zxxiklijx9r4557iw6qnf1vhdzavs3i1rba4w9a4pzr56jkq0m5";
+  };
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  propagatedBuildInputs = [ setuptools setuptools-git-versioning ];
+
+  postInstall = ''
+    wrapProgram $out/bin/ufbt \
+      --set FBT_TOOLCHAIN_PATH ${flipperzero-toolchain}/opt/flipperzero-toolchain
+  '';
+
+  meta = with lib;
+    {
+      description = "uFBT is a cross-platform tool for building applications for Flipper Zero. It is a simplified version of Flipper Build Tool (FBT).";
+      mainProgram = "ufbt";
+      homepage = "https://github.com/flipperdevices/flipperzero-ufbt";
+      license = licenses.gpl3;
+      maintainers = with maintainers; [ CodeRadu ];
+    };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ce8a0ef360fd..8a13832ebcd9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -40586,6 +40586,11 @@ with pkgs;
 
   uacme = callPackage ../tools/admin/uacme { };
 
+  ufbt = callPackage ../development/tools/build-managers/ufbt {
+    inherit (python3Packages)
+    buildPythonPackage setuptools setuptools-git-versioning;
+  };
+
   ufiformat = callPackage ../tools/system/ufiformat { };
 
   ums = callPackage ../servers/ums { };
