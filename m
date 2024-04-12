From: "Wayne Van Son" <waynevanson@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] py-slvs: init at 1.0.6
Date: Fri, 12 Apr 2024 08:56:00 +0000
Message-ID: <303561.patch.60f7c8a32752@nixpkgs.nixlore.dev>
In-Reply-To: <303561@nixpkgs.nixlore.dev>
References: <303561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303561/commits/60f7c8a32752d8839b8a539d75488eddbec53aa7
X-GitHub-Login: waynevanson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |  6 +++
 .../python-modules/py-slvs/default.nix        | 42 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 50 insertions(+)
 create mode 100644 pkgs/development/python-modules/py-slvs/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 77321baf7320..867b7ba01434 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -21269,6 +21269,12 @@
     github = "water-sucks";
     githubId = 68445574;
   };
+  waynevanson = {
+    name = "Wayne Van Son";
+    email = "waynevanson@gmail.com";
+    github = "waynevanson";
+    githubId = 29592214;
+  };
   waynr = {
     name = "Wayne Warren";
     email = "wayne.warren.s@gmail.com";
diff --git a/pkgs/development/python-modules/py-slvs/default.nix b/pkgs/development/python-modules/py-slvs/default.nix
new file mode 100644
index 000000000000..f7f7150bb65f
--- /dev/null
+++ b/pkgs/development/python-modules/py-slvs/default.nix
@@ -0,0 +1,42 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, cmake
+, ninja
+, scikit-build
+, setuptools
+, wheel
+}:
+
+buildPythonPackage rec {
+  pname = "py-slvs";
+  version = "1.0.6";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "realthunder";
+    repo = "slvs_py";
+    rev = "v${version}";
+    hash = "sha256-7uJQq+3eLvAVr+TKbgLfRK099ImzGKeZSTwGMtWugFI=";
+    fetchSubmodules = true;
+  };
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+    scikit-build
+    setuptools
+    wheel
+  ];
+
+  pythonImportsCheck = [ "py_slvs" ];
+
+  meta = with lib; {
+    description = "SolveSpace Python binding package source";
+    homepage = "https://github.com/realthunder/slvs_py";
+    license = licenses.mpl20; # FIXME - Not the actual license.
+    maintainers = with maintainers; [
+      waynevanson
+    ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2226189c0815..feaf76efe438 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13882,6 +13882,8 @@ self: super: with self; {
 
   slugid = callPackage ../development/python-modules/slugid { };
 
+  py-slvs = callPackage ../development/python-modules/py-slvs { };
+
   sly = callPackage ../development/python-modules/sly { };
 
   smart-meter-texas = callPackage ../development/python-modules/smart-meter-texas { };
