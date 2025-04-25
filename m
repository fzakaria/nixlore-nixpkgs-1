From: "Stefan Wiehler" <me@sephalon.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python313Packages.benqprojector: init at 0.1.6
Date: Fri, 25 Apr 2025 13:01:09 +0000
Message-ID: <401747.patch.118abb46f849@nixpkgs.nixlore.dev>
In-Reply-To: <401747@nixpkgs.nixlore.dev>
References: <401747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401747/commits/118abb46f8497ee430d36c0a409449d30f3f08cf
X-GitHub-Login: sephalon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit fc2e71670085393fc85dab6676d16458e1b61dd9)
---
 .../python-modules/benqprojector/default.nix  | 45 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/development/python-modules/benqprojector/default.nix

diff --git a/pkgs/development/python-modules/benqprojector/default.nix b/pkgs/development/python-modules/benqprojector/default.nix
new file mode 100644
index 000000000000..4dd1e9c0fea8
--- /dev/null
+++ b/pkgs/development/python-modules/benqprojector/default.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatchling,
+  hatch-vcs,
+  pyserial,
+  pyserial-asyncio-fast,
+}:
+
+buildPythonPackage rec {
+  pname = "benqprojector";
+  version = "0.1.6";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "rrooggiieerr";
+    repo = "benqprojector.py";
+    tag = version;
+    hash = "sha256-Ys2C44kr5gd6tXO51OFRx4YVKVRGLfFPCYDFGt+gN0c=";
+  };
+
+  build-system = [
+    hatchling
+    hatch-vcs
+  ];
+
+  dependencies = [
+    pyserial
+    pyserial-asyncio-fast
+  ];
+
+  # Test cases require an actual serial/telnet connection to a projector
+  doCheck = false;
+
+  pythonImportsCheck = [ "benqprojector" ];
+
+  meta = rec {
+    description = "Python library to control BenQ projectors";
+    homepage = "https://github.com/rrooggiieerr/benqprojector.py";
+    changelog = "${homepage}/releases/tag/${version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ sephalon ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e59e190851e1..5d1637056aef 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1659,6 +1659,8 @@ self: super: with self; {
 
   beniget = callPackage ../development/python-modules/beniget { };
 
+  benqprojector = callPackage ../development/python-modules/benqprojector { };
+
   bentoml = callPackage ../development/python-modules/bentoml { };
 
   berkeleydb = callPackage ../development/python-modules/berkeleydb { };
