From: "Malik" <abdelmalik.najhi@stud.hs-kempten.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] systemdunitparser: init
Date: Wed, 26 Feb 2025 18:13:43 +0000
Message-ID: <385337.patch.b3db1151f4fd@nixpkgs.nixlore.dev>
In-Reply-To: <385337@nixpkgs.nixlore.dev>
References: <385337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385337/commits/b3db1151f4fdf3fd2023f312b436d778e4bd5305
X-GitHub-Login: malikwirin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../systemdunitparser/default.nix             | 36 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/development/python-modules/systemdunitparser/default.nix

diff --git a/pkgs/development/python-modules/systemdunitparser/default.nix b/pkgs/development/python-modules/systemdunitparser/default.nix
new file mode 100644
index 000000000000..11307c5cfe71
--- /dev/null
+++ b/pkgs/development/python-modules/systemdunitparser/default.nix
@@ -0,0 +1,36 @@
+{
+  buildPythonPackage,
+  lib,
+  fetchFromGitHub,
+  setuptools,
+  wheel,
+}:
+
+buildPythonPackage rec {
+  pname = "systemdunitparser";
+  version = "0.3";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "sgallagher";
+    repo = "systemdunitparser";
+    rev = version;
+    hash = "sha256-lcvXEieaifPUDhLdaz2FXaNdbw7wKR+x/kC+MMDT0tE=";
+  };
+
+  build-system = [
+    setuptools
+    wheel
+  ];
+
+  pythonImportsCheck = [
+    "SystemdUnitParser"
+  ];
+
+  meta = {
+    description = "SystemdUnitParser is an extension to Python's configparser.RawConfigParser to properly parse systemd unit files";
+    homepage = "https://github.com/sgallagher/systemdunitparser";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ malik ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3e35b43fbe0c..e1cfbe295703 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16057,6 +16057,8 @@ self: super: with self; {
     inherit (pkgs) systemd;
   };
 
+  systemdunitparser = callPackage ../development/python-modules/systemdunitparser { };
+
   sysv-ipc = callPackage ../development/python-modules/sysv-ipc { };
 
   syrupy = callPackage ../development/python-modules/syrupy { };
