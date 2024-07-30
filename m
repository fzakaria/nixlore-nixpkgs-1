From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python312Packages.sleekxmppfs: init at 1.4.1
Date: Tue, 30 Jul 2024 16:58:38 +0000
Message-ID: <331128.patch.d733e2ac7ec5@nixpkgs.nixlore.dev>
In-Reply-To: <331128@nixpkgs.nixlore.dev>
References: <331128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331128/commits/d733e2ac7ec5575549371f4674f6537e0732e78a
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/sleekxmppfs/default.nix    | 42 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 44 insertions(+)
 create mode 100644 pkgs/development/python-modules/sleekxmppfs/default.nix

diff --git a/pkgs/development/python-modules/sleekxmppfs/default.nix b/pkgs/development/python-modules/sleekxmppfs/default.nix
new file mode 100644
index 000000000000..d24fe4b40d27
--- /dev/null
+++ b/pkgs/development/python-modules/sleekxmppfs/default.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  dnspython,
+  pyasn1,
+  pyasn1-modules,
+}:
+
+buildPythonPackage rec {
+  pname = "sleekxmppfs";
+  version = "1.4.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "aszymanik";
+    repo = "SleekXMPP";
+    rev = "refs/tags/sleek-${version}";
+    hash = "sha256-E2S4fMk5dRr8g42iOYmKOknHX7NS6EZ/LAZKc1v3dPg=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    dnspython
+    pyasn1
+    pyasn1-modules
+  ];
+
+  pythonImportsCheck = [ "sleekxmppfs" ];
+
+  # tests weren't adapted for the fork
+  doCheck = false;
+
+  meta = {
+    description = "A fork of SleekXMPP with TLS cert validation disabled, intended only to be used with the sucks project";
+    license = lib.licenses.mit;
+    homepage = "https://github.com/aszymanik/SleekXMPP";
+    maintainers = with lib.maintainers; [ dotlambda ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0bac1c527c65..6a240a61de02 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14380,6 +14380,8 @@ self: super: with self; {
 
   sleekxmpp = callPackage ../development/python-modules/sleekxmpp { };
 
+  sleekxmppfs = callPackage ../development/python-modules/sleekxmppfs { };
+
   sleepyq = callPackage ../development/python-modules/sleepyq { };
 
   slicedimage = callPackage ../development/python-modules/slicedimage { };
