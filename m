From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] python312Packages.girder-client: init at 3.2.6
Date: Thu, 31 Oct 2024 04:51:45 +0000
Message-ID: <352534.patch.69e4ff7a6188@nixpkgs.nixlore.dev>
In-Reply-To: <352534@nixpkgs.nixlore.dev>
References: <352534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352534/commits/69e4ff7a6188478e4d69e255eb2bddd0dccc1fe8
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/girder-client/default.nix  | 54 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 56 insertions(+)
 create mode 100644 pkgs/development/python-modules/girder-client/default.nix

diff --git a/pkgs/development/python-modules/girder-client/default.nix b/pkgs/development/python-modules/girder-client/default.nix
new file mode 100644
index 000000000000..4b0e6815d51e
--- /dev/null
+++ b/pkgs/development/python-modules/girder-client/default.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  buildPythonPackage,
+  pythonOlder,
+  fetchFromGitHub,
+  setuptools,
+  setuptools-scm,
+  click,
+  diskcache,
+  requests,
+  requests-toolbelt,
+}:
+
+buildPythonPackage rec {
+  pname = "girder-client";
+  version = "3.2.6";
+  pyproject = true;
+
+  disabled = pythonOlder "3.8";
+
+  src = fetchFromGitHub {
+    owner = "girder";
+    repo = "girder";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-/lRD01ll4FL6cVOmBDECARLXxeMJggeVx4pHWCqcGwI=";
+  };
+
+  sourceRoot = "${src.name}/clients/python";
+
+  build-system = [
+    setuptools-scm
+  ];
+
+  dependencies = [
+    click
+    diskcache
+    requests
+    requests-toolbelt
+    setuptools # uses `pkg_resources` at runtime
+  ];
+
+  pythonImportsCheck = [ "girder_client" ];
+
+  doCheck = false; # no tests
+
+  meta = {
+    description = "Client for interacting with the Girder data management platform";
+    homepage = "http://girder.readthedocs.io";
+    changelog = "https://github.com/girder/girder/releases/tag/v${version}";
+    mainProgram = "girder-cli";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ bcdarwin ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2b79a753fb66..ca6c1b68d376 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5159,6 +5159,8 @@ self: super: with self; {
 
   gipc = callPackage ../development/python-modules/gipc { };
 
+  girder-client = callPackage ../development/python-modules/girder-client { };
+
   gistyc = callPackage ../development/python-modules/gistyc { };
 
   git-annex-adapter =
