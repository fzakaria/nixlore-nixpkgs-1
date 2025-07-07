From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.satel-integra: init at 0.3.7
Date: Mon, 07 Jul 2025 06:00:37 +0000
Message-ID: <423109.patch.e1b3c800621f@nixpkgs.nixlore.dev>
In-Reply-To: <423109@nixpkgs.nixlore.dev>
References: <423109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423109/commits/e1b3c800621f07f0c2bc390e7ff2fb7e756d0758
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/satel-integra/default.nix  | 45 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/development/python-modules/satel-integra/default.nix

diff --git a/pkgs/development/python-modules/satel-integra/default.nix b/pkgs/development/python-modules/satel-integra/default.nix
new file mode 100644
index 000000000000..2204e0cd9a37
--- /dev/null
+++ b/pkgs/development/python-modules/satel-integra/default.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pythonOlder,
+  setuptools,
+  click,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "satel-integra";
+  version = "0.3.7";
+  pyproject = true;
+
+  disabled = pythonOlder "3.6";
+
+  src = fetchFromGitHub {
+    owner = "c-soft";
+    repo = "satel_integra";
+    tag = version;
+    hash = "sha256-nCFb8NaZQ6TO4aXCSpbbHGkJr3nJVkt1R4hi9mts070=";
+  };
+
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace "'pytest-runner'," ""
+  '';
+
+  build-system = [ setuptools ];
+
+  dependencies = [ click ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "satel_integra" ];
+
+  meta = {
+    description = "Communication library and basic testing tool for Satel Integra alarm system";
+    homepage = "https://github.com/c-soft/satel_integra";
+    changelog = "https://github.com/c-soft/satel_integra/releases/tag/${version}";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4c954353961a..8acb125daed8 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15894,6 +15894,8 @@ self: super: with self; {
 
   sasmodels = callPackage ../development/python-modules/sasmodels { };
 
+  satel-integra = callPackage ../development/python-modules/satel-integra { };
+
   sbom2dot = callPackage ../development/python-modules/sbom2dot { };
 
   sbom4files = callPackage ../development/python-modules/sbom4files { };
