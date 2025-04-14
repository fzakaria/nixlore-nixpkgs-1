From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.dynaconf: init at 3.2.10
Date: Mon, 14 Apr 2025 22:22:39 +0000
Message-ID: <398695.patch.262b3b393418@nixpkgs.nixlore.dev>
In-Reply-To: <398695@nixpkgs.nixlore.dev>
References: <398695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398695/commits/262b3b393418bfcb3aa973cc7ca6e3c2006c87f9
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/dynaconf/default.nix       | 34 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/development/python-modules/dynaconf/default.nix

diff --git a/pkgs/development/python-modules/dynaconf/default.nix b/pkgs/development/python-modules/dynaconf/default.nix
new file mode 100644
index 000000000000..f2342cf5da59
--- /dev/null
+++ b/pkgs/development/python-modules/dynaconf/default.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  ansible-core,
+}:
+
+buildPythonPackage rec {
+  pname = "dynaconf";
+  version = "3.2.10";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "dynaconf";
+    repo = "dynaconf";
+    tag = version;
+    hash = "sha256-xY5fCkhZP3nY2QnTtauLhbiEhUgANeavoxYsm5DsIFc=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [ ansible-core ];
+
+  pythonImportsCheck = [ "dynaconf" ];
+
+  meta = {
+    description = "Dynamic configurator for Python Project";
+    homepage = "https://github.com/dynaconf/dynaconf";
+    changelog = "https://github.com/dynaconf/dynaconf/blob/${src.tag}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ emaryn ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5b9247f789bb..b90e8bebafc1 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4248,6 +4248,8 @@ self: super: with self; {
 
   dyn = callPackage ../development/python-modules/dyn { };
 
+  dynaconf = callPackage ../development/python-modules/dynaconf { };
+
   dynalite-devices = callPackage ../development/python-modules/dynalite-devices { };
 
   dynalite-panel = callPackage ../development/python-modules/dynalite-panel { };
