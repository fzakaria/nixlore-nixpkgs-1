From: "Gwenn Le Bihan" <hey@ewen.works>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.xacro: init at 2.0.13
Date: Thu, 22 May 2025 12:50:45 +0000
Message-ID: <409754.patch.d79c79308aee@nixpkgs.nixlore.dev>
In-Reply-To: <409754@nixpkgs.nixlore.dev>
References: <409754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409754/commits/d79c79308aee9882c30e10777f3f46a28e49e4c8
X-GitHub-Login: gwennlbh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |  6 +++
 .../python-modules/xacro/default.nix          | 42 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 50 insertions(+)
 create mode 100644 pkgs/development/python-modules/xacro/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 7628b396dff5..23dfadf817f0 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -9493,6 +9493,12 @@
     githubId = 443978;
     name = "Gabriel Volpe";
   };
+  gwennlbh = {
+    email = "gwenn.lebihan7@gmail.com";
+    github = "gwennlbh";
+    githubId = 39094199;
+    name = "Gwenn Le Bihan";
+  };
   gwg313 = {
     email = "gwg313@pm.me";
     matrix = "@gwg313:matrix.org";
diff --git a/pkgs/development/python-modules/xacro/default.nix b/pkgs/development/python-modules/xacro/default.nix
new file mode 100644
index 000000000000..2c59e28f1445
--- /dev/null
+++ b/pkgs/development/python-modules/xacro/default.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  setuptools-scm,
+  pyyaml,
+}:
+
+buildPythonPackage rec {
+  pname = "xacro";
+  version = "2.0.13";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "ros";
+    repo = "xacro";
+    rev = version;
+    hash = "sha256-L9hPAKUb4sajI7tKnCvDdWGIOo7MidtijCyLHOr8qTg=";
+  };
+
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
+
+  dependencies = [
+    pyyaml
+  ];
+
+  pythonImportsCheck = [
+    "xacro"
+  ];
+
+  meta = {
+    description = "Xacro is an XML macro language. With xacro, you can construct shorter and more readable XML files by using macros that expand to larger XML expressions";
+    homepage = "https://github.com/ros/xacro";
+    changelog = "https://github.com/ros/xacro/blob/${src.rev}/CHANGELOG.rst";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ gwennlbh ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f43159224541..cebce45f3cfa 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -19170,6 +19170,8 @@ self: super: with self; {
 
   x690 = callPackage ../development/python-modules/x690 { };
 
+  xacro = callPackage ../development/python-modules/xacro { };
+
   xapian = callPackage ../development/python-modules/xapian { inherit (pkgs) xapian; };
 
   xarray = callPackage ../development/python-modules/xarray { };
