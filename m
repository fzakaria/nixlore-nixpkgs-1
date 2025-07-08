From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.psnawp: init at 3.0.0
Date: Tue, 08 Jul 2025 02:12:54 +0000
Message-ID: <423362.patch.e076be283531@nixpkgs.nixlore.dev>
In-Reply-To: <423362@nixpkgs.nixlore.dev>
References: <423362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423362/commits/e076be2835318f794bfa3961b6c8d36bd7e1c1ed
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/psnawp/default.nix         | 57 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 59 insertions(+)
 create mode 100644 pkgs/development/python-modules/psnawp/default.nix

diff --git a/pkgs/development/python-modules/psnawp/default.nix b/pkgs/development/python-modules/psnawp/default.nix
new file mode 100644
index 000000000000..771d9ac24dcf
--- /dev/null
+++ b/pkgs/development/python-modules/psnawp/default.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pythonOlder,
+  poetry-core,
+  pycountry,
+  pyrate-limiter,
+  requests,
+  typing-extensions,
+  pytestCheckHook,
+  python-dotenv,
+  pytest-vcr,
+}:
+
+buildPythonPackage rec {
+  pname = "psnawp";
+  version = "3.0.0";
+  pyproject = true;
+
+  disabled = pythonOlder "3.10";
+
+  src = fetchFromGitHub {
+    owner = "isFakeAccount";
+    repo = "psnawp";
+    tag = "v${version}";
+    hash = "sha256-JS8VGwIsCr21rwjXCRUXsoVHfFyLTZtgp+ZJcXWCCsQ=";
+  };
+
+  build-system = [ poetry-core ];
+
+  dependencies = [
+    pycountry
+    pyrate-limiter
+    requests
+    typing-extensions
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    python-dotenv
+    pytest-vcr
+  ];
+
+  # Tests require PlayStation Network credentials
+  doCheck = false;
+
+  pythonImportsCheck = [ "psnawp_api" ];
+
+  meta = {
+    description = "Python API Wrapper for PlayStation Network API";
+    homepage = "https://github.com/isFakeAccount/psnawp";
+    changelog = "https://github.com/isFakeAccount/psnawp/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 577faeab5382..a7a74aff7936 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12025,6 +12025,8 @@ self: super: with self; {
 
   psd-tools = callPackage ../development/python-modules/psd-tools { };
 
+  psnawp = callPackage ../development/python-modules/psnawp { };
+
   psrpcore = callPackage ../development/python-modules/psrpcore { };
 
   psutil = callPackage ../development/python-modules/psutil { };
