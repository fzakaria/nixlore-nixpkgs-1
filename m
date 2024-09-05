From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python312Packages.sysrsync: init at 1.1.1
Date: Thu, 05 Sep 2024 23:37:58 +0000
Message-ID: <339931.patch.589165439ba2@nixpkgs.nixlore.dev>
In-Reply-To: <339931@nixpkgs.nixlore.dev>
References: <339931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339931/commits/589165439ba23f58d9bc6f791bfe8a129f1994f2
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/sysrsync/default.nix       | 45 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/development/python-modules/sysrsync/default.nix

diff --git a/pkgs/development/python-modules/sysrsync/default.nix b/pkgs/development/python-modules/sysrsync/default.nix
new file mode 100644
index 000000000000..809ca324cce1
--- /dev/null
+++ b/pkgs/development/python-modules/sysrsync/default.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  poetry-core,
+  setuptools,
+  rsync,
+  toml,
+}:
+
+buildPythonPackage rec {
+  pname = "sysrsync";
+  version = "1.1.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "gchamon";
+    repo = pname;
+    rev = "refs/tags/${version}";
+    hash = "sha256-2Sz3JrNmIGOnad+qjRzbAgsFEzDtwBT0KLEFyQKZra4=";
+  };
+
+  postPatch = ''
+    substituteInPlace sysrsync/command_maker.py \
+      --replace-fail "'rsync'" "'${rsync}/bin/rsync'"
+  '';
+
+  build-system = [
+    poetry-core
+    setuptools
+  ];
+
+  dependencies = [
+    toml
+  ];
+
+  pythonImportsCheck = [ "sysrsync" ];
+
+  meta = with lib; {
+    description = "Simple and safe system's rsync wrapper for Python";
+    homepage = "https://github.com/gchamon/sysrsync";
+    license = licenses.mit;
+    maintainers = with maintainers; [ veprbl ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2dad059a3965..351ea1f87167 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15033,6 +15033,8 @@ self: super: with self; {
 
   syslog-rfc5424-formatter = callPackage ../development/python-modules/syslog-rfc5424-formatter { };
 
+  sysrsync = callPackage ../development/python-modules/sysrsync { };
+
   systembridge = callPackage ../development/python-modules/systembridge { };
 
   systembridgeconnector = callPackage ../development/python-modules/systembridgeconnector { };
