From: "Spencer Pogorzelski" <34356756+spencerpogo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] python3Packages.libbs: init at 2.8.0
Date: Mon, 30 Dec 2024 05:26:47 +0000
Message-ID: <369305.patch.9721e398a4ba@nixpkgs.nixlore.dev>
In-Reply-To: <369305@nixpkgs.nixlore.dev>
References: <369305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369305/commits/9721e398a4bab2224b54c7895f73f66a38877483
X-GitHub-Login: spencerpogo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/libbs/default.nix          | 54 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 56 insertions(+)
 create mode 100644 pkgs/development/python-modules/libbs/default.nix

diff --git a/pkgs/development/python-modules/libbs/default.nix b/pkgs/development/python-modules/libbs/default.nix
new file mode 100644
index 000000000000..a31af467594b
--- /dev/null
+++ b/pkgs/development/python-modules/libbs/default.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  filelock,
+  ghidra-bridge,
+  jfx-bridge,
+  platformdirs,
+  prompt-toolkit,
+  psutil,
+  pycparser,
+  pyhidra,
+  setuptools,
+  toml,
+  tqdm,
+  wheel,
+}:
+
+buildPythonPackage rec {
+  pname = "libbs";
+  version = "2.8.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "binsync";
+    repo = "libbs";
+    tag = "v${version}";
+    hash = "sha256-YCLl5e/ecZQ6MZwQ9FRDtBHLwG5DltYSaH5q4Xy5D0M=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    toml
+    pycparser
+    prompt-toolkit
+    tqdm
+    jfx-bridge
+    ghidra-bridge
+    psutil
+    pyhidra
+    platformdirs
+    filelock
+  ];
+
+  pythonImportsCheck = [ "libbs" ];
+
+  meta = {
+    description = "Library for writing plugins in any decompiler: includes API lifting, common data formatting, and GUI abstraction";
+    homepage = "https://github.com/binsync/libbs";
+    license = lib.licenses.bsd2;
+    maintainers = with lib.maintainers; [ scoder12 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 63222e374f80..62393d21b25d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7448,6 +7448,8 @@ self: super: with self; {
 
   libagent = callPackage ../development/python-modules/libagent { };
 
+  libbs = callPackage ../development/python-modules/libbs { };
+
   pa-ringbuffer = callPackage ../development/python-modules/pa-ringbuffer { };
 
   lib4sbom = callPackage ../development/python-modules/lib4sbom { };
