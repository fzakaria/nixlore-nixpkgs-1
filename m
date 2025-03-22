From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.ipython-pygments-lexers: init at 1.1.1
Date: Sat, 22 Mar 2025 22:27:37 +0000
Message-ID: <392216.patch.1953bd7c9b46@nixpkgs.nixlore.dev>
In-Reply-To: <392216@nixpkgs.nixlore.dev>
References: <392216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392216/commits/1953bd7c9b4679e0fd23e1b9d187b7bb0b317d3c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pygments lexers for syntax-highlighting IPython code & sessions

https://github.com/ipython/ipython-pygments-lexers
---
 .../ipython-pygments-lexers/default.nix       | 37 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/development/python-modules/ipython-pygments-lexers/default.nix

diff --git a/pkgs/development/python-modules/ipython-pygments-lexers/default.nix b/pkgs/development/python-modules/ipython-pygments-lexers/default.nix
new file mode 100644
index 000000000000..e85bff660682
--- /dev/null
+++ b/pkgs/development/python-modules/ipython-pygments-lexers/default.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  flit-core,
+  pygments,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "ipython-pygments-lexers";
+  version = "1.1.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "ipython";
+    repo = "ipython-pygments-lexers";
+    tag = version;
+    hash = "sha256-p2WrFvCzHOuxPec9Wc1/xT6+fEUdcdDC1HTNmu5dm5Q=";
+  };
+
+  build-system = [ flit-core ];
+
+  dependencies = [ pygments ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "ipython_pygments_lexers" ];
+
+  meta = {
+    description = "Pygments lexers for syntax-highlighting IPython code & sessions";
+    homepage = "https://github.com/ipython/ipython-pygments-lexers";
+    changelog = "https://github.com/ipython/ipython-pygments-lexers/releases/tag/${src.tag}";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 91c1643f8a60..7a01a550b0b3 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6624,6 +6624,8 @@ self: super: with self; {
 
   ipython-genutils = callPackage ../development/python-modules/ipython-genutils { };
 
+  ipython-pygments-lexers = callPackage ../development/python-modules/ipython-pygments-lexers { };
+
   ipython = callPackage ../development/python-modules/ipython { };
 
   ipython-sql = callPackage ../development/python-modules/ipython-sql { };
