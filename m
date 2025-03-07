From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] python3Packages.docopt-subcommands: init at 4.0.0-unstable-2020-01-06
Date: Fri, 07 Mar 2025 16:59:52 +0000
Message-ID: <387962.patch.a23c97c08005@nixpkgs.nixlore.dev>
In-Reply-To: <387962@nixpkgs.nixlore.dev>
References: <387962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387962/commits/a23c97c08005d8bd6ecab2261c110bd938dae0fa
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../docopt-subcommands/default.nix            | 40 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/development/python-modules/docopt-subcommands/default.nix

diff --git a/pkgs/development/python-modules/docopt-subcommands/default.nix b/pkgs/development/python-modules/docopt-subcommands/default.nix
new file mode 100644
index 000000000000..1ee538957aac
--- /dev/null
+++ b/pkgs/development/python-modules/docopt-subcommands/default.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  docopt,
+  pytestCheckHook,
+  hypothesis,
+}:
+
+buildPythonPackage {
+  pname = "docopt-subcommands";
+  version = "4.0.0-unstable-2020-01-06";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "abingham";
+    repo = "docopt-subcommands";
+    rev = "5693cbac24701c53e55fa182c1d563736e6a0557"; # no tags
+    hash = "sha256-bNFmRMzyC9BQB/J0ACqYxkS7lHG4CWd5/by7QgCopFo=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [ docopt ];
+
+  pythonImportsCheck = [ "docopt_subcommands" ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    hypothesis
+  ];
+
+  meta = {
+    description = "Create subcommand-based CLI programs with docopt";
+    homepage = "https://github.com/abingham/docopt-subcommands";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ sigmanificient ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 69f3030e8d00..9146579d4e41 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3860,6 +3860,8 @@ self: super: with self; {
 
   docopt-ng = callPackage ../development/python-modules/docopt-ng { };
 
+  docopt-subcommands = callPackage ../development/python-modules/docopt-subcommands { };
+
   docplex = callPackage ../development/python-modules/docplex { };
 
   docrep = callPackage ../development/python-modules/docrep { };
