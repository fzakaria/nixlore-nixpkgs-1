From: "Radik Islamov" <vizid1337@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.audiofs: init at 0.3
Date: Mon, 26 Aug 2024 21:46:48 +0000
Message-ID: <337568.patch.d61289fc0775@nixpkgs.nixlore.dev>
In-Reply-To: <337568@nixpkgs.nixlore.dev>
References: <337568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337568/commits/d61289fc07755532e2aa750f5ba9c9f8137e45f6
X-GitHub-Login: ViZiD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/audiofs/package.nix           |  4 ++
 .../python-modules/audiofs/default.nix        | 46 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 52 insertions(+)
 create mode 100644 pkgs/by-name/au/audiofs/package.nix
 create mode 100644 pkgs/development/python-modules/audiofs/default.nix

diff --git a/pkgs/by-name/au/audiofs/package.nix b/pkgs/by-name/au/audiofs/package.nix
new file mode 100644
index 000000000000..eef5eead3d2d
--- /dev/null
+++ b/pkgs/by-name/au/audiofs/package.nix
@@ -0,0 +1,4 @@
+{ python3 }:
+
+with python3.pkgs;
+toPythonApplication audiofs
diff --git a/pkgs/development/python-modules/audiofs/default.nix b/pkgs/development/python-modules/audiofs/default.nix
new file mode 100644
index 000000000000..29d21650674a
--- /dev/null
+++ b/pkgs/development/python-modules/audiofs/default.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  fetchpatch,
+  setuptools,
+  fuse,
+}:
+
+buildPythonPackage {
+  pname = "audiofs";
+  version = "0.3";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "steelcandy2";
+    repo = "audiofs";
+    rev = "4fc4a5e432c9eae6b051918d62145236d8fbbd13";
+    hash = "sha256-DcLR3soQd/5iXEmqVtRMWFsQWl+MubRCx9IcucWNp7c=";
+  };
+
+  patches = [
+    (fetchpatch {
+      name = "drop-python2-support.patch";
+      url = "https://patch-diff.githubusercontent.com/raw/steelcandy2/audiofs/pull/1.patch";
+      hash = "sha256-2dVf5yXLk0e5pUKqUr5Zoc3TpPQxItjFZzida8l96wo=";
+    })
+  ];
+
+  build-system = [ setuptools ];
+
+  dependencies = [ fuse ];
+
+  pythonImportsCheck = [ "audiofs" ];
+
+  # no tests
+  doCheck = false;
+
+  meta = {
+    description = "Audio-related FUSE filesystems";
+    longDescription = "Audio-related FUSE filesystems, along with optional music directory management and MPD music server integration";
+    homepage = "https://github.com/steelcandy2/audiofs";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ vizid ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5cfbe4612672..fbed8d42590e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -985,6 +985,8 @@ self: super: with self; {
     inherit (pkgs.darwin.apple_sdk.frameworks) AudioToolbox AudioUnit CoreServices;
   };
 
+  audiofs = callPackage ../development/python-modules/audiofs { };
+
   auditok = callPackage ../development/python-modules/auditok { };
 
   auditwheel = callPackage ../development/python-modules/auditwheel {
