From: "testvalue" <wgordon@redhat.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.jinja2-git-dir: init at 0.5.0
Date: Tue, 13 May 2025 13:16:44 +0000
Message-ID: <406748.patch.cf80a2030657@nixpkgs.nixlore.dev>
In-Reply-To: <406748@nixpkgs.nixlore.dev>
References: <406748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406748/commits/cf80a2030657577129143782cfdde30cc06d1f56
X-GitHub-Login: wgordon17
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |  6 +++
 .../python-modules/jinja2-git-dir/default.nix | 37 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 45 insertions(+)
 create mode 100644 pkgs/development/python-modules/jinja2-git-dir/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 7d12a8d498fa..170bae3fe377 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -28757,6 +28757,12 @@
     github = "wfdewith";
     githubId = 2306085;
   };
+  wgordon17 = {
+    email = "will@gordoncode.dev";
+    github = "wgordon17";
+    githubId = 22222756;
+    name = "Will Gordon";
+  };
   wgunderwood = {
     email = "wg.underwood13@gmail.com";
     github = "WGUNDERWOOD";
diff --git a/pkgs/development/python-modules/jinja2-git-dir/default.nix b/pkgs/development/python-modules/jinja2-git-dir/default.nix
new file mode 100644
index 000000000000..4f9d47044557
--- /dev/null
+++ b/pkgs/development/python-modules/jinja2-git-dir/default.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pythonOlder,
+  jinja2,
+  hatchling,
+}:
+
+buildPythonPackage rec {
+  pname = "jinja2-git-dir";
+  version = "0.5.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "gordon-code";
+    repo = "jinja2-git-dir";
+    tag = "v${version}";
+    hash = "sha256-YYdwZ0Hypd2fihpsQ6gPht6vHqcpeYP41TahC9jgxzQ=";
+  };
+
+  build-system = [ hatchling ];
+
+  dependencies = [ jinja2 ];
+
+  # Tests require a git repo
+  doCheck = false;
+
+  pythonImportsCheck = [ "jinja2_git_dir" ];
+
+  meta = {
+    homepage = "https://github.com/gordon-code/jinja2-git-dir/";
+    description = "Jinja2 filter extension for detecting if a directory is a git repository";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.wgordon17 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 07f3805cb669..5d933a3b979d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7837,6 +7837,8 @@ self: super: with self; {
 
   jinja2-git = callPackage ../development/python-modules/jinja2-git { };
 
+  jinja2-git-dir = callPackage ../development/python-modules/jinja2-git-dir { };
+
   jinja2-humanize-extension = callPackage ../development/python-modules/jinja2-humanize-extension { };
 
   jinja2-pluralize = callPackage ../development/python-modules/jinja2-pluralize { };
