From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/22] python313Packages.atopile-easy2kicad: init at 0.9.4
Date: Wed, 26 Mar 2025 01:31:18 +0000
Message-ID: <393261.patch.836c4459434a@nixpkgs.nixlore.dev>
In-Reply-To: <393261@nixpkgs.nixlore.dev>
References: <393261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393261/commits/836c4459434a30ffb08c69ffb03fcfc3be3bfad9
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../atopile-easyeda2kicad/default.nix         | 45 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/development/python-modules/atopile-easyeda2kicad/default.nix

diff --git a/pkgs/development/python-modules/atopile-easyeda2kicad/default.nix b/pkgs/development/python-modules/atopile-easyeda2kicad/default.nix
new file mode 100644
index 000000000000..be856d53ed31
--- /dev/null
+++ b/pkgs/development/python-modules/atopile-easyeda2kicad/default.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatchling,
+  hatch-vcs,
+  pydantic,
+  requests,
+}:
+
+buildPythonPackage rec {
+  pname = "atopile-easyeda2kicad";
+  version = "0.9.4";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "atopile";
+    repo = "easyeda2kicad.py";
+    tag = "v${version}";
+    hash = "sha256-pdP91tWeyQWh9ow02EXA2XIUsaexitX1R/OeyFQJ9vI=";
+  };
+
+  build-system = [
+    hatchling
+    hatch-vcs
+  ];
+
+  dependencies = [
+    pydantic
+    requests
+  ];
+
+  pythonImportsCheck = [ "easyeda2kicad" ];
+
+  doCheck = false; # no tests
+
+  meta = {
+    description = "Convert any LCSC components (including EasyEDA) to KiCad library";
+    homepage = "https://github.com/atopile/easyeda2kicad.py";
+    changelog = "https://github.com/atopile/easyeda2kicad.py/releases/tag/v${version}";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [ sigmanificient ];
+    mainProgram = "easyeda2kicad";
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5fbe22e1cbeb..127657c027ec 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1095,6 +1095,8 @@ self: super: with self; {
 
   atopile = callPackage ../development/python-modules/atopile { };
 
+  atopile-easyeda2kicad = callPackage ../development/python-modules/atopile-easyeda2kicad { };
+
   atproto = callPackage ../development/python-modules/atproto { };
 
   atpublic = callPackage ../development/python-modules/atpublic { };
