From: "Merlin Humml" <megoettlinger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] pythonPackages.mawk: init at 0.1.4
Date: Wed, 20 Nov 2024 12:55:35 +0000
Message-ID: <357554.patch.eb81f677c796@nixpkgs.nixlore.dev>
In-Reply-To: <357554@nixpkgs.nixlore.dev>
References: <357554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357554/commits/eb81f677c796b51fdbc02f7b134b04d9271115d1
X-GitHub-Login: mgttlinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/mawk/default.nix           | 35 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/development/python-modules/mawk/default.nix

diff --git a/pkgs/development/python-modules/mawk/default.nix b/pkgs/development/python-modules/mawk/default.nix
new file mode 100644
index 000000000000..4870e054031c
--- /dev/null
+++ b/pkgs/development/python-modules/mawk/default.nix
@@ -0,0 +1,35 @@
+{
+  buildPythonPackage,
+  fetchFromGitHub,
+  lib,
+  poetry-core,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "mawk";
+  version = "0.1.4";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    repo = "mawk";
+    owner = "jhidding";
+    tag = "v${version}";
+    hash = "sha256-Z/kQ1h+uQWzO4FYJ7Lok9GiXgTHuoQq9icBevPmlVPM=";
+  };
+
+  build-system = [
+    poetry-core
+  ];
+
+  pythonImportCheck = [ "mawk" ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  meta = src.meta // {
+    description = "Python implementation of a line processor with Awk-like semanticsn";
+    maintainers = with lib.maintainers; [ mgttlinger ];
+    platforms = poetry-core.meta.platforms;
+    license = lib.licenses.asl20;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 54ce24d46f25..b9f4f4a317bc 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9475,6 +9475,8 @@ self: super: with self; {
 
   mautrix-appservice = self.mautrix; # alias 2019-12-28
 
+  mawk = callPackage ../development/python-modules/mawk { };
+
   maxcube-api = callPackage ../development/python-modules/maxcube-api { };
 
   maxminddb = callPackage ../development/python-modules/maxminddb { };
