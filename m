From: "Johannes Fleck" <jfleck@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] python3Packages.yoctopuce: init at 2.1.16772
Date: Wed, 07 May 2025 19:22:38 +0000
Message-ID: <405028.patch.8e15605fd2a5@nixpkgs.nixlore.dev>
In-Reply-To: <405028@nixpkgs.nixlore.dev>
References: <405028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405028/commits/8e15605fd2a53fc98d9d644d5aed05a6dc765e6e
X-GitHub-Login: Bohreromir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../python-modules/yoctopuce/default.nix      | 44 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/development/python-modules/yoctopuce/default.nix

diff --git a/pkgs/development/python-modules/yoctopuce/default.nix b/pkgs/development/python-modules/yoctopuce/default.nix
new file mode 100644
index 000000000000..787e530154ff
--- /dev/null
+++ b/pkgs/development/python-modules/yoctopuce/default.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  hatchling,
+  libyapi,
+  python,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "yoctopuce";
+  version = "2.1.16772";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit (finalAttrs) pname version;
+    hash = "sha256-M3Cm5uoemUVccFIAxb+v3urKbiP/r0vpaqCLsUmDauQ=";
+  };
+
+  # Use libyapi built from source instead of the bundled prebuilt binaries.
+  postPatch = ''
+    substituteInPlace yoctopuce/yocto_api.py \
+      --replace-fail '    _yApiCLibFile = ""' \
+                     '    _yApiCLibFile = "${lib.getLib libyapi}/lib/libyapi.so.1"'
+  '';
+
+  build-system = [ hatchling ];
+
+  postInstall = ''
+    rm -r $out/${python.sitePackages}/yoctopuce/cdll
+  '';
+
+  pythonImportsCheck = [ "yoctopuce.yocto_api" ];
+
+  meta = {
+    description = "Official Yoctopuce library for Python";
+    homepage = "https://www.yoctopuce.com/EN/libraries.php";
+    changelog = "https://www.yoctopuce.com/EN/release_notes.php?sessionid=-1&file=YoctoLib.python.57762.zip";
+    downloadPage = "https://github.com/yoctopuce/yoctolib_python";
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [ bohreromir ];
+    inherit (libyapi.meta) platforms;
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ae933f4122a8..fc262b211880 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -23417,6 +23417,8 @@ self: super: with self; {
 
   yfinance = callPackage ../development/python-modules/yfinance { };
 
+  yoctopuce = callPackage ../development/python-modules/yoctopuce { };
+
   yoda = toPythonModule (pkgs.yoda.override { python3 = python; });
 
   yolink-api = callPackage ../development/python-modules/yolink-api { };
