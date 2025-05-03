From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] garble: 0.10.2 -> 0.14.2
Date: Sat, 03 May 2025 11:00:08 +0000
Message-ID: <403891.patch.6dbb9722bac2@nixpkgs.nixlore.dev>
In-Reply-To: <403891@nixpkgs.nixlore.dev>
References: <403891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403891/commits/6dbb9722bac24c1264d7708ac21452cd8f18e4b9
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/beanie/default.nix         | 32 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/development/python-modules/beanie/default.nix

diff --git a/pkgs/development/python-modules/beanie/default.nix b/pkgs/development/python-modules/beanie/default.nix
new file mode 100644
index 000000000000..865e183d684d
--- /dev/null
+++ b/pkgs/development/python-modules/beanie/default.nix
@@ -0,0 +1,32 @@
+{
+  buildPythonPackage,
+  lib,
+  fetchFromGitHub,
+  flit,
+  pydantic,
+  motor,
+  click,
+toml,
+lazy-model,
+typing-extensions,
+}:
+
+buildPythonPackage rec {
+  pname = "beanie";
+  version = "1.29.0";
+  pyproject = true;
+
+  build-system = [
+    flit
+  ];
+
+  src = fetchFromGitHub {
+    owner = "BeanieODM";
+    repo = "beanie";
+    tag = version;
+    hash = "";
+  };
+
+  dependencies =[pydantic motor click toml lazy-model typing-extensions];
+
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 24f416d720f1..be9f2b71bf05 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1724,6 +1724,8 @@ self: super: with self; {
 
   beanhub-import = callPackage ../development/python-modules/beanhub-import { };
 
+  beanie = callPackage ../development/python-modules/beanie { };
+
   beanquery = callPackage ../development/python-modules/beanquery { };
 
   beanstalkc = callPackage ../development/python-modules/beanstalkc { };
