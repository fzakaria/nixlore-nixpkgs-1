From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/23] python3Packages.pyclang: init at 0.4.2
Date: Sat, 24 Aug 2024 11:26:41 +0000
Message-ID: <336992.patch.baf95f5e96f9@nixpkgs.nixlore.dev>
In-Reply-To: <336992@nixpkgs.nixlore.dev>
References: <336992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336992/commits/baf95f5e96f9cad3d5674764a01545ee806cb4f6
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyclang/default.nix        | 32 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyclang/default.nix

diff --git a/pkgs/development/python-modules/pyclang/default.nix b/pkgs/development/python-modules/pyclang/default.nix
new file mode 100644
index 000000000000..fbe3aa2facf1
--- /dev/null
+++ b/pkgs/development/python-modules/pyclang/default.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  wheel,
+}:
+
+buildPythonPackage rec {
+  pname = "pyclang";
+  version = "0.4.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "espressif";
+    repo = "clang-tidy-runner";
+    rev = "v${version}";
+    hash = "sha256-UiSKt8p6VuviKzP1xq9oqtxVlyz9Dhj/HcqLYmklmjo=";
+  };
+
+  build-system = [ setuptools ];
+
+  pythonImportsCheck = [ "pyclang" ];
+
+  meta = {
+    description = "Clang Tidy Runner";
+    homepage = "https://github.com/espressif/clang-tidy-runner";
+    changelog = "https://github.com/espressif/clang-tidy-runner/blob/${src.rev}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ nim65s ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ecde466a15a2..c6c3d7044e13 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11252,6 +11252,8 @@ self: super: with self; {
 
   pychromecast = callPackage ../development/python-modules/pychromecast { };
 
+  pyclang = callPackage ../development/python-modules/pyclang { };
+
   pyclimacell = callPackage ../development/python-modules/pyclimacell { };
 
   pyclip = callPackage ../development/python-modules/pyclip { };
