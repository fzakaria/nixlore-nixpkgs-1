From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 098/100] python313Packages.audioop-lts: init at 0.2.1
Date: Fri, 08 Nov 2024 22:49:50 +0000
Message-ID: <354627.patch.6297a64a36e1@nixpkgs.nixlore.dev>
In-Reply-To: <354627@nixpkgs.nixlore.dev>
References: <354627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354627/commits/6297a64a36e1c613cc7f2c40979c8e7ce8a73d34
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/audioop-lts/default.nix    | 43 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 45 insertions(+)
 create mode 100644 pkgs/development/python-modules/audioop-lts/default.nix

diff --git a/pkgs/development/python-modules/audioop-lts/default.nix b/pkgs/development/python-modules/audioop-lts/default.nix
new file mode 100644
index 000000000000..b25454bf0671
--- /dev/null
+++ b/pkgs/development/python-modules/audioop-lts/default.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  buildPythonPackage,
+  pythonOlder,
+  fetchFromGitHub,
+  setuptools,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "audioop-lts";
+  version = "0.2.1";
+  pyproject = true;
+
+  disabled = pythonOlder "3.13";
+
+  src = fetchFromGitHub {
+    owner = "AbstractUmbra";
+    repo = "audioop";
+    rev = "refs/tags/${version}";
+    hash = "sha256-tx5/dcyEfHlYRohfYW/t0UkLiZ9LJHmI8g3sC3+DGAE=";
+  };
+
+  build-system = [ setuptools ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  preCheck = ''
+    rm -rf audioop
+  '';
+
+  pythonImportsCheck = [
+    "audioop"
+  ];
+
+  meta = {
+    changelog = "https://github.com/AbstractUmbra/audioop/releases/tag/${version}";
+    description = "An LTS port of Python's `audioop` module";
+    homepage = "https://github.com/AbstractUmbra/audioop";
+    license = lib.licenses.psfl;
+    maintainers = with lib.maintainers; [ hexa ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9cd37049411a..594b9a9197e1 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -984,6 +984,8 @@ self: super: with self; {
 
   audio-metadata = callPackage ../development/python-modules/audio-metadata { };
 
+  audioop-lts = callPackage ../development/python-modules/audioop-lts { };
+
   audioread = callPackage ../development/python-modules/audioread { };
 
   audiotools = callPackage ../development/python-modules/audiotools {
