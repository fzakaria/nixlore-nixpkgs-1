From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.vulkan: init at 1.3.275.1
Date: Wed, 17 Jul 2024 13:29:11 +0000
Message-ID: <327919.patch.6883507e9d10@nixpkgs.nixlore.dev>
In-Reply-To: <327919@nixpkgs.nixlore.dev>
References: <327919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327919/commits/6883507e9d10c74629ed423493816ec3278e70a1
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/vulkan/default.nix         | 46 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 48 insertions(+)
 create mode 100644 pkgs/development/python-modules/vulkan/default.nix

diff --git a/pkgs/development/python-modules/vulkan/default.nix b/pkgs/development/python-modules/vulkan/default.nix
new file mode 100644
index 000000000000..7b057ee8296d
--- /dev/null
+++ b/pkgs/development/python-modules/vulkan/default.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  vulkan-loader,
+  pysdl2,
+  jinja2,
+  inflection,
+  xmltodict,
+  cffi,
+}:
+
+buildPythonPackage rec {
+  pname = "vulkan";
+  version = "1.3.275.1";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-XPeWHLSk5g0GPrgVFHwiiSRFdbdaRRIInMboqVm5ltI=";
+  };
+
+  postPatch = ''
+    substituteInPlace vulkan/_vulkan.py \
+      --replace-fail 'lib = ffi.dlopen(name)' 'lib = ffi.dlopen("${vulkan-loader}/lib/" + name)'
+  '';
+
+  dependencies = [
+    pysdl2
+    jinja2
+    inflection
+    xmltodict
+    cffi
+  ];
+
+  # Not needed as we already patched pysdl2 with our SDL path
+  pythonRemoveDeps = [ "pysdl2-dll" ];
+
+  pythonImportsCheck = [ "vulkan" ];
+
+  meta = {
+    description = "Ultimate Python binding for Vulkan API";
+    homepage = "https://github.com/realitix/vulkan";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ aleksana ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 09df81c93322..bdbd879860cb 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17503,6 +17503,8 @@ self: super: with self; {
 
   vulcan-api = callPackage ../development/python-modules/vulcan-api { };
 
+  vulkan = callPackage ../development/python-modules/vulkan { };
+
   vultr = callPackage ../development/python-modules/vultr { };
 
   vulture = callPackage ../development/python-modules/vulture { };
