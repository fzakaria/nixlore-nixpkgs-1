From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] python312Packages.funk: init at 0.5.0
Date: Mon, 16 Dec 2024 20:13:10 +0000
Message-ID: <365681.patch.eb0f6a6d7e9c@nixpkgs.nixlore.dev>
In-Reply-To: <365681@nixpkgs.nixlore.dev>
References: <365681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365681/commits/eb0f6a6d7e9c02fe33de6a8f833ad7821dbc778a
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/funk/default.nix           | 40 ++++++++++++++++++
 .../python-modules/tempman/default.nix        | 41 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 83 insertions(+)
 create mode 100644 pkgs/development/python-modules/funk/default.nix
 create mode 100644 pkgs/development/python-modules/tempman/default.nix

diff --git a/pkgs/development/python-modules/funk/default.nix b/pkgs/development/python-modules/funk/default.nix
new file mode 100644
index 000000000000..74a619639211
--- /dev/null
+++ b/pkgs/development/python-modules/funk/default.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  precisely,
+  gitUpdater,
+}:
+
+buildPythonPackage rec {
+  pname = "funk";
+  version = "0.5.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "mwilliamson";
+    repo = "funk";
+    tag = version;
+    hash = "sha256-dEq3zyA8rtNt0sui2TfQ3OUSCZ0XDMOdthcqt/QrCsU=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [ precisely ];
+
+  pythonImportsCheck = [ "funk" ];
+
+  # Disabling tests, they rely on Nose which is outdated and not supported
+  doCheck = false;
+
+  passthru.updateScripts = gitUpdater { };
+
+  meta = {
+    description = "A mocking framework for Python, influenced by JMock";
+    homepage = "https://github.com/mwilliamson/funk";
+    changelog = "https://github.com/mwilliamson/funk/blob/${src.tag}/NEWS";
+    license = lib.licenses.bsd2;
+    maintainers = with lib.maintainers; [ drupol ];
+  };
+}
diff --git a/pkgs/development/python-modules/tempman/default.nix b/pkgs/development/python-modules/tempman/default.nix
new file mode 100644
index 000000000000..8941d3e73313
--- /dev/null
+++ b/pkgs/development/python-modules/tempman/default.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  wheel,
+}:
+
+buildPythonPackage rec {
+  pname = "tempman";
+  version = "0.1.3";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "mwilliamson";
+    repo = "python-tempman";
+    rev = version;
+    hash = "sha256-EHTnlT3vcmyjyyS3QCJXjAuZqOEc0i11rEb6zfX6rDY=";
+  };
+
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace-fail 'read("README")' '""'
+  '';
+
+  build-system = [
+    setuptools
+    wheel
+  ];
+
+  pythonImportsCheck = [
+    "tempman"
+  ];
+
+  meta = {
+    description = "Create and clean up temporary directories";
+    homepage = "https://github.com/mwilliamson/python-tempman";
+    license = lib.licenses.bsd2;
+    maintainers = with lib.maintainers; [ drupol ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2301eb0d2cb9..16f7bafdb851 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4965,6 +4965,8 @@ self: super: with self; {
 
   funcy = callPackage ../development/python-modules/funcy { };
 
+  funk = callPackage ../development/python-modules/funk { };
+
   funsor = callPackage ../development/python-modules/funsor { };
 
   furl = callPackage ../development/python-modules/furl { };
