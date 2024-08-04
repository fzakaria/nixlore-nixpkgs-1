From: "nicoo" <nicoo@mur.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3.apt-repo: init at 0-unstable-2023-09-27
Date: Sun, 04 Aug 2024 16:44:22 +0000
Message-ID: <332292.patch.810018d310cd@nixpkgs.nixlore.dev>
In-Reply-To: <332292@nixpkgs.nixlore.dev>
References: <332292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332292/commits/810018d310cd97592a4509c42adecb919e4b81ae
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/apt-repo/default.nix       | 36 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/development/python-modules/apt-repo/default.nix

diff --git a/pkgs/development/python-modules/apt-repo/default.nix b/pkgs/development/python-modules/apt-repo/default.nix
new file mode 100644
index 000000000000..5b0f7e76844e
--- /dev/null
+++ b/pkgs/development/python-modules/apt-repo/default.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  fetchFromGitHub,
+  unstableGitUpdater,
+
+  buildPythonPackage,
+  pytestCheckHook,
+  pythonOlder,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "apt-repo";
+  version = "0-unstable-2023-09-27";
+  pyproject = true;
+  disabled = pythonOlder "3.5";
+
+  src = fetchFromGitHub {
+    owner = "brennerm";
+    repo = "python-apt-repo";
+    rev = "0287c59317f9ec8e8edbf7c228665a7010f758e7";
+    hash = "sha256-9PA6AIeMXpaDc9g+rYpzwhf4ts3Xb31rvAUgDebTG4A=";
+  };
+  passthru.updateScript = unstableGitUpdater {};
+
+  build-system = [ setuptools ];
+
+  pythonImportsCheck = [ "apt_repo" ];
+
+  meta = with lib; {
+    description = "Python library to query APT repositories";
+    homepage = "https://github.com/brennerm/python-apt-repo";
+    license = licenses.mit;
+    maintainers = with maintainers; [ nicoo ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f22815913e25..0169cd8d69ed 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -711,6 +711,8 @@ self: super: with self; {
 
   apsw = callPackage ../development/python-modules/apsw { };
 
+  apt-repo = callPackage ../development/python-modules/apt-repo { };
+
   apycula = callPackage ../development/python-modules/apycula { };
 
   aqipy-atmotech = callPackage ../development/python-modules/aqipy-atmotech { };
