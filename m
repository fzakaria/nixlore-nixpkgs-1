From: "David Wronek" <david.wronek@mainlining.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.exscript: init at 2.6-unstable-2025-08-05
Date: Tue, 24 Jun 2025 05:52:41 +0000
Message-ID: <419458.patch.7b43aa21e6d5@nixpkgs.nixlore.dev>
In-Reply-To: <419458@nixpkgs.nixlore.dev>
References: <419458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419458/commits/7b43aa21e6d5a8ee09ca666eb12362341b5ddaf2
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: David Wronek <david.wronek@mainlining.org>
---
 .../python-modules/exscript/default.nix       | 73 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 75 insertions(+)
 create mode 100644 pkgs/development/python-modules/exscript/default.nix

diff --git a/pkgs/development/python-modules/exscript/default.nix b/pkgs/development/python-modules/exscript/default.nix
new file mode 100644
index 000000000000..3142c4bd42b0
--- /dev/null
+++ b/pkgs/development/python-modules/exscript/default.nix
@@ -0,0 +1,73 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  configparser,
+  paramiko,
+  pycryptodomex,
+  setuptools,
+}:
+buildPythonPackage {
+  pname = "exscript";
+  version = "2.6-unstable-2025-08-05";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "knipknap";
+    repo = "exscript";
+    rev = "6fd60076e2b56875faf65ea63de272aba223d40b";
+    hash = "sha256-EUkE4BK17NoQJenIibfz4junYiJ4uVHRK4xqfCae/AQ=";
+  };
+
+  build-tools = [ setuptools ];
+
+  dependencies = [
+    configparser
+    paramiko
+    pycryptodomex
+    setuptools
+  ];
+
+  pythonRemoveDeps = [ "future" ];
+
+  postPatch = ''
+    substituteInPlace Exscript/version.py \
+      --replace-fail "DEVELOPMENT" "2.6"
+
+    substituteInPlace Exscript/servers/sshd.py \
+      --replace-fail "base64.decodestring" "base64.decodebytes"
+
+    substituteInPlace Exscript/emulators/command.py \
+      --replace-fail "from past.builtins import execfile" "" \
+      --replace-fail "execfile(filename, args)" "exec(open(filename).read(), args)"
+
+    substituteInPlace \
+      Exscript/logger.py \
+      Exscript/protocols/dummy.py \
+      Exscript/protocols/protocol.py \
+      Exscript/protocols/telnet.py \
+      Exscript/protocols/telnetlib.py \
+      Exscript/servers/httpd.py \
+      Exscript/util/collections.py \
+      Exscript/util/file.py \
+      Exscript/util/interact.py \
+      Exscript/util/url.py \
+      tests/Exscript/protocols/ProtocolTest.py \
+      tests/Exscript/workqueue/JobTest.py \
+      tests/Exscript/workqueue/PipelineTest.py \
+        --replace-fail "from future import standard_library" "" \
+        --replace-fail "standard_library.install_aliases()" ""
+  '';
+
+  # Included tests require internet
+  doCheck = false;
+  pythonImportsCheck = [ "Exscript" ];
+
+  meta = {
+    description = "Automating Telnet and SSH";
+    homepage = "https://github.com/knipknap/exscript";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ ungeskriptet ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f7d5d702dbad..b6f108e6eefd 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4876,6 +4876,8 @@ self: super: with self; {
 
   exrex = callPackage ../development/python-modules/exrex { };
 
+  exscript = callPackage ../development/python-modules/exscript { };
+
   extension-helpers = callPackage ../development/python-modules/extension-helpers { };
 
   extract-msg = callPackage ../development/python-modules/extract-msg { };
