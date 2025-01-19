From: "Infinidoge" <infinidoge@inx.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] ssh-python: init at 1.1.1
Date: Sun, 19 Jan 2025 20:19:39 +0000
Message-ID: <375143.patch.33c6cafdddac@nixpkgs.nixlore.dev>
In-Reply-To: <375143@nixpkgs.nixlore.dev>
References: <375143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375143/commits/33c6cafdddac70d5fd7d18f05794da983dc9b1e6
X-GitHub-Login: Infinidoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ssh-python/default.nix     | 46 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 48 insertions(+)
 create mode 100644 pkgs/development/python-modules/ssh-python/default.nix

diff --git a/pkgs/development/python-modules/ssh-python/default.nix b/pkgs/development/python-modules/ssh-python/default.nix
new file mode 100644
index 000000000000..eac4194a0871
--- /dev/null
+++ b/pkgs/development/python-modules/ssh-python/default.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  cython,
+  openssl,
+  zlib,
+  libssh,
+}:
+
+buildPythonPackage rec {
+  pname = "ssh-python";
+  version = "1.1.1";
+
+  src = fetchFromGitHub {
+    owner = "ParallelSSH";
+    repo = "ssh-python";
+    tag = version;
+    hash = "sha256-kidz4uHT5C8TUROLGQUHihemYtwOoWZQNw7ElbwYKLM=";
+  };
+
+  build-system = [ setuptools ];
+  nativeBuildInputs = [
+    cython
+  ];
+  buildInputs = [
+    openssl
+    zlib
+    libssh
+  ];
+
+  env = {
+    SYSTEM_LIBSSH = true;
+  };
+
+  pythonImportsCheck = [ "ssh" ];
+
+  meta = {
+    description = "Python bindings for libssh C library";
+    homepage = "https://github.com/ParallelSSH/ssh-python";
+    changelog = "https://github.com/ParallelSSH/ssh-python/blob/${version}/Changelog.rst";
+    license = lib.licenses.lgpl21Only;
+    maintainers = with lib.maintainers; [ infinidoge ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5a8874b6eeb7..da9379202e22 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15516,6 +15516,8 @@ self: super: with self; {
 
   sshtunnel = callPackage ../development/python-modules/sshtunnel { };
 
+  ssh-python = callPackage ../development/python-modules/ssh-python { };
+
   sslib = callPackage ../development/python-modules/sslib { };
 
   ssg = callPackage ../development/python-modules/ssg { };
