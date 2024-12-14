From: "Lan Tian" <xuyh0120@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/13] python3Packages.modelscope: init at 1.21.0
Date: Sat, 14 Dec 2024 08:52:50 +0000
Message-ID: <365139.patch.d14b8e175345@nixpkgs.nixlore.dev>
In-Reply-To: <365139@nixpkgs.nixlore.dev>
References: <365139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365139/commits/d14b8e1753450a59051067f3a6982b90fdd039f9
X-GitHub-Login: xddxdd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/modelscope/default.nix     | 62 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 64 insertions(+)
 create mode 100644 pkgs/development/python-modules/modelscope/default.nix

diff --git a/pkgs/development/python-modules/modelscope/default.nix b/pkgs/development/python-modules/modelscope/default.nix
new file mode 100644
index 000000000000..1efd3eb14020
--- /dev/null
+++ b/pkgs/development/python-modules/modelscope/default.nix
@@ -0,0 +1,62 @@
+{
+  fetchFromGitHub,
+  lib,
+  buildPythonPackage,
+  # Dependencies
+  addict,
+  attrs,
+  datasets,
+  einops,
+  oss2,
+  pillow,
+  python-dateutil,
+  requests,
+  scipy,
+  setuptools,
+  simplejson,
+  sortedcontainers,
+  tqdm,
+  transformers,
+  urllib3,
+}:
+buildPythonPackage rec {
+  pname = "modelscope";
+  version = "1.21.0";
+  src = fetchFromGitHub {
+    owner = "modelscope";
+    repo = "modelscope";
+    tag = "v${version}";
+    hash = "sha256-2Ydi6ijsdfBZJBMHqn7/hs1vvaiKvcuoWHtuHbkc1Ok=";
+  };
+
+  propagatedBuildInputs = [
+    addict
+    attrs
+    datasets
+    einops
+    oss2
+    pillow
+    python-dateutil
+    requests
+    scipy
+    setuptools
+    simplejson
+    sortedcontainers
+    tqdm
+    transformers
+    urllib3
+  ];
+
+  preInstall = ''
+    pushd package
+  '';
+
+  pythonImportsCheck = [ "modelscope" ];
+
+  meta = {
+    maintainers = with lib.maintainers; [ xddxdd ];
+    description = "Bring the notion of Model-as-a-Service to life";
+    homepage = "https://www.modelscope.cn/";
+    license = with lib.licenses; [ asl20 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7787050fd0a4..92d8a1f917ee 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8334,6 +8334,8 @@ self: super: with self; {
 
   moderngl-window = callPackage ../development/python-modules/moderngl-window { };
 
+  modelscope = callPackage ../development/python-modules/modelscope { };
+
   modestmaps = callPackage ../development/python-modules/modestmaps { };
 
   mohawk = callPackage ../development/python-modules/mohawk { };
