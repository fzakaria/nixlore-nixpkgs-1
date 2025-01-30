From: "Infinidoge" <infinidoge@inx.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 091/100] ssh2-python: init at 1.1.2
Date: Thu, 30 Jan 2025 22:45:44 +0000
Message-ID: <378144.patch.3845246a8683@nixpkgs.nixlore.dev>
In-Reply-To: <378144@nixpkgs.nixlore.dev>
References: <378144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378144/commits/3845246a8683bcf011becc042b895aff55c2ef66
X-GitHub-Login: coat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ssh2-python/default.nix    | 46 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 48 insertions(+)
 create mode 100644 pkgs/development/python-modules/ssh2-python/default.nix

diff --git a/pkgs/development/python-modules/ssh2-python/default.nix b/pkgs/development/python-modules/ssh2-python/default.nix
new file mode 100644
index 000000000000..275e0250810e
--- /dev/null
+++ b/pkgs/development/python-modules/ssh2-python/default.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  cython,
+  openssl,
+  zlib,
+  libssh2,
+}:
+
+buildPythonPackage rec {
+  pname = "ssh2-python";
+  version = "1.1.2";
+
+  src = fetchFromGitHub {
+    owner = "ParallelSSH";
+    repo = "ssh2-python";
+    tag = version;
+    hash = "sha256-nNMe7BTHI4O9Ueyq2YxtHat4BrrtiWGFkKHwUu/NtkM=";
+  };
+
+  build-system = [ setuptools ];
+  nativeBuildInputs = [
+    cython
+  ];
+  buildInputs = [
+    openssl
+    zlib
+    libssh2
+  ];
+
+  env = {
+    SYSTEM_LIBSSH2 = true;
+  };
+
+  pythonImportsCheck = [ "ssh2" ];
+
+  meta = {
+    description = "Python bindings for libssh2 C library";
+    homepage = "https://github.com/ParallelSSH/ssh2-python";
+    changelog = "https://github.com/ParallelSSH/ssh2-python/blob/${version}/Changelog.rst";
+    license = lib.licenses.lgpl21Only;
+    maintainers = with lib.maintainers; [ infinidoge ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ef38c8031afc..c50dd12d9048 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15546,6 +15546,8 @@ self: super: with self; {
 
   ssh-python = callPackage ../development/python-modules/ssh-python { };
 
+  ssh2-python = callPackage ../development/python-modules/ssh2-python { };
+
   sslib = callPackage ../development/python-modules/sslib { };
 
   ssg = callPackage ../development/python-modules/ssg { };
