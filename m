From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] python3Packages.easyeda2ato: init at 0.6.5
Date: Fri, 07 Mar 2025 16:59:51 +0000
Message-ID: <387962.patch.bae59b9f7284@nixpkgs.nixlore.dev>
In-Reply-To: <387962@nixpkgs.nixlore.dev>
References: <387962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387962/commits/bae59b9f7284133b59673c14bb116ec8facdc6b4
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

easyda2ato
---
 .../python-modules/easyeda2ato/default.nix    | 41 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/development/python-modules/easyeda2ato/default.nix

diff --git a/pkgs/development/python-modules/easyeda2ato/default.nix b/pkgs/development/python-modules/easyeda2ato/default.nix
new file mode 100644
index 000000000000..362b07e2ce67
--- /dev/null
+++ b/pkgs/development/python-modules/easyeda2ato/default.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+  pydantic,
+  requests,
+}:
+
+buildPythonPackage rec {
+  pname = "easyeda2ato";
+  version = "0.2.7";
+  pyproject = true;
+
+  # repo version does not match
+  src = fetchPypi {
+    inherit pname version;
+
+    hash = "sha256-bHhBN+h9Vx9Q4wZVKxMzkEEXzV7hKoQz8i+JpkSFsYA=";
+  };
+
+  build-system = [ setuptools ];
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
+    homepage = "https://github.com/uPesy/easyeda2kicad.py";
+    changelog = "https://github.com/uPesy/easyeda2kicad.py/releases/tag/v${version}";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [ sigmanificient ];
+    mainProgram = "easyeda2kicad";
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1bc389344f29..69f3030e8d00 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4074,6 +4074,8 @@ self: super: with self; {
 
   easydict = callPackage ../development/python-modules/easydict { };
 
+  easyeda2ato = callPackage ../development/python-modules/easyeda2ato { };
+
   easyenergy = callPackage ../development/python-modules/easyenergy { };
 
   easygui = callPackage ../development/python-modules/easygui { };
