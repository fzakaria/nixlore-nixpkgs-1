From: "CodeRadu" <47945947+CodeRadu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] ufbt: init at 0.2.5
Date: Tue, 11 Feb 2025 19:09:09 +0000
Message-ID: <381255.patch.a906a22734bb@nixpkgs.nixlore.dev>
In-Reply-To: <381255@nixpkgs.nixlore.dev>
References: <381255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381255/commits/a906a22734bb3a413d1cb5573c5ff0ac0529e04c
X-GitHub-Login: CodeRadu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/uf/ufbt/package.nix | 37 ++++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix  |  4 ++++
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/uf/ufbt/package.nix

diff --git a/pkgs/by-name/uf/ufbt/package.nix b/pkgs/by-name/uf/ufbt/package.nix
new file mode 100644
index 000000000000..736d58045d1a
--- /dev/null
+++ b/pkgs/by-name/uf/ufbt/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+  setuptools-git-versioning,
+  flipperzero-toolchain,
+}:
+
+buildPythonPackage rec {
+  pname = "ufbt";
+  version = "0.2.5";
+  format = "pyproject";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-pQI8pSn5X6ISJ2rlEIfe6je4g7PY8HhKITl1GemMvf8=";
+  };
+
+  propagatedBuildInputs = [
+    setuptools
+    setuptools-git-versioning
+  ];
+
+  makeWrapperArgs = [
+    "--set-default FBT_TOOLCHAIN_PATH ${flipperzero-toolchain}/opt/flipperzero-toolchain"
+  ];
+
+  meta = {
+    description = "Cross-platform tool for building applications for Flipper Zero";
+    mainProgram = "ufbt";
+    homepage = "https://github.com/flipperdevices/flipperzero-ufbt";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ CodeRadu ];
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2d787cf1f43a..f062f83a4911 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7420,6 +7420,10 @@ with pkgs;
     };
   }));
 
+  ufbt = callPackage ../by-name/uf/ufbt/package.nix {
+    inherit (python3Packages) buildPythonPackage setuptools setuptools-git-versioning;
+  };
+
   ansible-builder = with python3Packages; toPythonApplication ansible-builder;
 
   ansible-doctor = callPackage ../tools/admin/ansible/doctor.nix { };
