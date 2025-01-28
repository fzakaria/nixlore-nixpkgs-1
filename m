From: "Kat Inskip" <kat@inskip.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/19] python3Packages.cppyy: init at 3.5.0
Date: Tue, 28 Jan 2025 10:32:31 +0000
Message-ID: <377524.patch.1f0a94d042f1@nixpkgs.nixlore.dev>
In-Reply-To: <377524@nixpkgs.nixlore.dev>
References: <377524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377524/commits/1f0a94d042f1bc82cd4c053cc719611347e0ff6a
X-GitHub-Login: kittywitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/cppyy/default.nix          | 48 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  8 ++++
 2 files changed, 56 insertions(+)
 create mode 100644 pkgs/development/python-modules/cppyy/default.nix

diff --git a/pkgs/development/python-modules/cppyy/default.nix b/pkgs/development/python-modules/cppyy/default.nix
new file mode 100644
index 000000000000..4193b8a76f2b
--- /dev/null
+++ b/pkgs/development/python-modules/cppyy/default.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  fetchFromGitHub,
+  pkg-config,
+  cmake,
+  buildPythonPackage,
+  setuptools,
+  wheel,
+  pip,
+  cppyy-cling,
+  cppyy-backend,
+  CPyCppyy,
+}:
+buildPythonPackage rec {
+  pname = "cppyy";
+  version = "3.5.0";
+
+  src = fetchFromGitHub {
+    owner = "wlav";
+    repo = pname;
+    rev = "${pname}-${version}";
+    hash = "sha256-Q40zV7t7iQBJKjqpsvhqcsVtwuYzJkfBRoT1iQxh6rc=";
+  };
+
+  nativeBuildInputs = [
+    setuptools
+    wheel
+    pip
+    cppyy-cling
+    cppyy-backend
+    CPyCppyy
+  ];
+
+  propagatedBuildInputs = [
+    cppyy-cling
+    cppyy-backend
+    CPyCppyy
+  ];
+
+  dontUseCmakeConfigure = true;
+
+  meta = with lib; {
+    homepage = "https://github.com/wlav/cppyy";
+    description = "Python C++ bindings interface based on Cling/LLVM";
+    license = licenses.bsd3Lbnl;
+    maintainers = with maintainers; [ kittywitch ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3ef71be85705..2e4435db2b28 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2690,8 +2690,16 @@ self: super: with self; {
 
   cppy = callPackage ../development/python-modules/cppy { };
 
+  cppyy = callPackage ../development/python-modules/cppyy { };
+
+  cppyy-cling = callPackage ../development/python-modules/cppyy-cling { };
+
+  cppyy-backend = callPackage ../development/python-modules/cppyy-backend { };
+
   cpufeature = callPackage ../development/python-modules/cpufeature { };
 
+  CPyCppyy = callPackage ../development/python-modules/cpycppyy { };
+
   cpyparsing = callPackage ../development/python-modules/cpyparsing { };
 
   craft-application = callPackage ../development/python-modules/craft-application { };
