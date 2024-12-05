From: "Leah Amelia Chen" <hi@pluie.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python312Packages.jack-client: init at 0.5.5
Date: Thu, 05 Dec 2024 23:18:20 +0000
Message-ID: <362243.patch.c997b662dc42@nixpkgs.nixlore.dev>
In-Reply-To: <362243@nixpkgs.nixlore.dev>
References: <362243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362243/commits/c997b662dc42f663ec45cb86dd20c81ebfd8431b
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/jack-client/default.nix    | 47 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 49 insertions(+)
 create mode 100644 pkgs/development/python-modules/jack-client/default.nix

diff --git a/pkgs/development/python-modules/jack-client/default.nix b/pkgs/development/python-modules/jack-client/default.nix
new file mode 100644
index 000000000000..2c2546a75c87
--- /dev/null
+++ b/pkgs/development/python-modules/jack-client/default.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  cffi,
+  libjack2,
+  nix-update-script,
+}:
+let
+  version = "0.5.5";
+in
+buildPythonPackage {
+  pname = "jack-client";
+  inherit version;
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "spatialaudio";
+    repo = "jackclient-python";
+    tag = version;
+    hash = "sha256-SqDHFUlAtGbT/UJALykPvdP7+5KUlZkMpwYDjq+rU98=";
+  };
+
+  build-system = [ setuptools ];
+  dependencies = [ cffi ];
+
+  # Imports check dlopens libjack :V
+  postFixup = ''
+    export LD_LIBRARY_PATH=${lib.makeLibraryPath [ libjack2 ]}
+  '';
+
+  pythonImportsCheck = [ "jack" ];
+
+  # No unit tests; doctests require actual running JACK environment
+  doCheck = false;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "JACK Audio Connection Kit (JACK) Client for Python";
+    homepage = "https://jackclient-python.readthedocs.io/";
+    changelog = "https://jackclient-python.readthedocs.io/en/${version}/version-history.html";
+    license = with lib.licenses; [ mit ];
+    maintainers = with lib.maintainers; [ pluiedev ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b493f35e4161..e43dff23c8cf 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6491,6 +6491,8 @@ self: super: with self; {
 
   jaconv = callPackage ../development/python-modules/jaconv { };
 
+  jack-client = callPackage ../development/python-modules/jack-client { };
+
   jaeger-client = callPackage ../development/python-modules/jaeger-client { };
 
   jalali-core = callPackage ../development/python-modules/jalali-core { };
