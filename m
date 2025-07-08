From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.evalidate: init at 2.0.5
Date: Tue, 08 Jul 2025 17:43:04 +0000
Message-ID: <423544.patch.9f5a48abda79@nixpkgs.nixlore.dev>
In-Reply-To: <423544@nixpkgs.nixlore.dev>
References: <423544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423544/commits/9f5a48abda79881b12538e6a24a8a4be7909dbe7
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/evalidate/default.nix      | 35 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/development/python-modules/evalidate/default.nix

diff --git a/pkgs/development/python-modules/evalidate/default.nix b/pkgs/development/python-modules/evalidate/default.nix
new file mode 100644
index 000000000000..efc99fbd3c48
--- /dev/null
+++ b/pkgs/development/python-modules/evalidate/default.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatchling,
+  conda,
+  jsonschema,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "evalidate";
+  version = "2.0.5";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "yaroslaff";
+    repo = "evalidate";
+    tag = "v${version}";
+    hash = "sha256-2WsvLHbzwHBRyrGCU6eGPl4psAlu8Ko4hRSFr5C+upw=";
+  };
+
+  build-system = [ hatchling ];
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "evalidate" ];
+
+  meta = {
+    description = "Safe and fast evaluation of untrusted user-supplied python expressions";
+    homepage = "https://github.com/yaroslaff/evalidate";
+    changelog = "https://github.com/yaroslaff/evalidate/releases";
+    maintainers = with lib.maintainers; [ pandapip1 ];
+    license = lib.licenses.mit;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 946865d79763..549164b093ad 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4739,6 +4739,8 @@ self: super: with self; {
 
   eval-type-backport = callPackage ../development/python-modules/eval-type-backport { };
 
+  evalidate = callPackage ../development/python-modules/evalidate { };
+
   evaluate = callPackage ../development/python-modules/evaluate { };
 
   evdev = callPackage ../development/python-modules/evdev { };
