From: "Nicholas Sielicki" <nix@opensource.nslick.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.specfile: init at 0.32.6
Date: Sun, 24 Nov 2024 06:10:51 +0000
Message-ID: <358631.patch.0995fa0c6b2a@nixpkgs.nixlore.dev>
In-Reply-To: <358631@nixpkgs.nixlore.dev>
References: <358631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358631/commits/0995fa0c6b2af3ad26c419a2accc14a23bdafef6
X-GitHub-Login: sielicki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a library from the packit project which provides a python interface for
parsing RPM spec files. It requires and uses pkgs.rpm/pkgs.python3Packages.rpm
under the hood for evaluation.

Signed-off-by: Nicholas Sielicki <nix@opensource.nslick.com>
---
 .../python-modules/specfile/default.nix       | 43 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 45 insertions(+)
 create mode 100644 pkgs/development/python-modules/specfile/default.nix

diff --git a/pkgs/development/python-modules/specfile/default.nix b/pkgs/development/python-modules/specfile/default.nix
new file mode 100644
index 000000000000..d4782e3a69d0
--- /dev/null
+++ b/pkgs/development/python-modules/specfile/default.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  setuptools-scm,
+  rpm,
+  nix-update-script,
+}:
+
+buildPythonPackage rec {
+  pname = "specfile";
+  version = "0.32.6";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "packit";
+    repo = "specfile";
+    rev = version;
+    hash = "sha256-rUrXlr0277r4XiOiNmq3FBfOKWZGVUSf+S8MBmUfl+8=";
+  };
+
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
+
+  propagatedBuildInputs = [ rpm ];
+  pythonImportsCheck = [
+    "specfile"
+    "rpm"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "A library for parsing and manipulating RPM spec files";
+    homepage = "https://packit.dev/specfile";
+    changelog = "https://github.com/packit/specfile/blob/${src.rev}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ sielicki ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3781cbfb0b26..3d16fee3f312 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14941,6 +14941,8 @@ self: super: with self; {
 
   speaklater3 = callPackage ../development/python-modules/speaklater3 { };
 
+  specfile = callPackage ../development/python-modules/specfile { };
+
   spectral-cube = callPackage ../development/python-modules/spectral-cube { };
 
   speechbrain = callPackage ../development/python-modules/speechbrain { };
