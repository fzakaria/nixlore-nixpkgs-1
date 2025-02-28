From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.icalendar-compatibility: init at 0.1.4
Date: Fri, 28 Feb 2025 13:37:02 +0000
Message-ID: <385801.patch.473c1988ab0e@nixpkgs.nixlore.dev>
In-Reply-To: <385801@nixpkgs.nixlore.dev>
References: <385801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385801/commits/473c1988ab0e3760a5dd48acf9256a127f7a4d96
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../icalendar-compatibility/default.nix       | 53 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 55 insertions(+)
 create mode 100644 pkgs/development/python-modules/icalendar-compatibility/default.nix

diff --git a/pkgs/development/python-modules/icalendar-compatibility/default.nix b/pkgs/development/python-modules/icalendar-compatibility/default.nix
new file mode 100644
index 000000000000..b5969bcca32b
--- /dev/null
+++ b/pkgs/development/python-modules/icalendar-compatibility/default.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatchling,
+  hatch-vcs,
+  icalendar,
+  pytestCheckHook,
+  git,
+}:
+
+buildPythonPackage rec {
+  pname = "icalendar-compatibility";
+  version = "0.1.4";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "niccokunzmann";
+    repo = "icalendar_compatibility";
+    tag = "v${version}";
+    hash = "sha256-h9rpbltNEPMteicPJ6oC32NsZS8QXQphLbC0Qiu7j5Q=";
+  };
+
+  # hatch-vcs tries to read the current git commit hash
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace 'dynamic = ["urls", "version"]' 'version = "${version}"'
+  '';
+
+  build-system = [
+    hatchling
+    hatch-vcs
+  ];
+
+  dependencies = [ icalendar ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    git
+  ];
+
+  pythonImportsCheck = [ "icalendar_compatibility" ];
+
+  # env.SETUPTOOLS_SCM_PRETEND_VERSION = version;
+
+  meta = {
+    homepage = "https://icalendar-compatibility.readthedocs.io/en/latest/";
+    changelog = "https://icalendar-compatibility.readthedocs.io/en/latest/changes.html";
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ erictapen ];
+  };
+
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0c046157350e..391b9ced629c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6306,6 +6306,8 @@ self: super: with self; {
 
   icalendar = callPackage ../development/python-modules/icalendar { };
 
+  icalendar-compatibility = callPackage ../development/python-modules/icalendar-compatibility { };
+
   icalevents = callPackage ../development/python-modules/icalevents { };
 
   icecream = callPackage ../development/python-modules/icecream { };
