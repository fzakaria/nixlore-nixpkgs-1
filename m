From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/22] python313Packages.kicadcliwrapper: init at 1.0.4
Date: Wed, 26 Mar 2025 01:31:17 +0000
Message-ID: <393261.patch.1d7c5611c502@nixpkgs.nixlore.dev>
In-Reply-To: <393261@nixpkgs.nixlore.dev>
References: <393261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393261/commits/1d7c5611c502e8181aee2c69e8be16885d42b64d
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../kicadcliwrapper/default.nix               | 46 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 48 insertions(+)
 create mode 100644 pkgs/development/python-modules/kicadcliwrapper/default.nix

diff --git a/pkgs/development/python-modules/kicadcliwrapper/default.nix b/pkgs/development/python-modules/kicadcliwrapper/default.nix
new file mode 100644
index 000000000000..9135e8ee1851
--- /dev/null
+++ b/pkgs/development/python-modules/kicadcliwrapper/default.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  poetry-core,
+  typing-extensions,
+}:
+
+buildPythonPackage rec {
+  pname = "kicadcliwrapper";
+  version = "1.0.4";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "atopile";
+    repo = "kicadcliwrapper";
+    tag = "v${version}";
+    hash = "sha256-S1Sd3TgLUIT1TcG8WbEgHgUqIcXvzVdvfwrPnpaK7/g=";
+  };
+
+  # this script is used the generated the bindings
+  # and is intended for development.
+  preCheck = ''
+    rm src/kicadcliwrapper/main.py
+  '';
+
+  build-system = [ poetry-core ];
+
+  dependencies = [ typing-extensions ];
+
+  pythonRemoveDeps = [ "black" ];
+
+  pythonImportsCheck = [
+    "kicadcliwrapper"
+    "kicadcliwrapper.lib"
+  ];
+
+  doCheck = false; # no tests
+
+  meta = {
+    description = "Strongly typed, auto-generated bindings for KiCAD's CLI";
+    homepage = "https://github.com/atopile/kicadcliwrapper";
+    license = with lib.licenses; [ mit ];
+    maintainers = with lib.maintainers; [ sigmanificient ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4fbd9256b879..5fbe22e1cbeb 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7735,6 +7735,8 @@ self: super: with self; {
 
   kicad = toPythonModule (pkgs.kicad.override { python3 = python; }).src;
 
+  kicadcliwrapper = callPackage ../development/python-modules/kicadcliwrapper { };
+
   kinparse = callPackage ../development/python-modules/kinparse { };
 
   kiss-headers = callPackage ../development/python-modules/kiss-headers { };
