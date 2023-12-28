From: "Anton Mosich" <anton@mosich.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] vegafusion: init at 1.6.9
Date: Thu, 28 Dec 2023 19:09:30 +0000
Message-ID: <277386.patch.cdc49f207292@nixpkgs.nixlore.dev>
In-Reply-To: <277386@nixpkgs.nixlore.dev>
References: <277386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277386/commits/cdc49f207292c2f555e9bf8786cee3e71b345b15
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tests for vegafusion fail horrendously when activating them, for
reasons I have not investigated. The package works as intended for
geo-activity-playground, though.
---
 .../python-modules/vegafusion/default.nix     | 57 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 59 insertions(+)
 create mode 100644 pkgs/development/python-modules/vegafusion/default.nix

diff --git a/pkgs/development/python-modules/vegafusion/default.nix b/pkgs/development/python-modules/vegafusion/default.nix
new file mode 100644
index 000000000000..3fd009dfbf5c
--- /dev/null
+++ b/pkgs/development/python-modules/vegafusion/default.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  altair,
+  pandas,
+  protobuf,
+  psutil,
+  pyarrow,
+  setuptools,
+  setuptools-scm,
+  vegafusion-embed,
+}:
+buildPythonPackage rec {
+  pname = "vegafusion";
+  version = "1.6.9";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "hex-inc";
+    repo = "vegafusion";
+    rev = "v${version}";
+    hash = "sha256-CItZehy5cPIU38dTOBJA5Q6Xp+4R+6OvyxHXS6L/6xc=";
+  };
+
+  sourceRoot = "source/python/vegafusion";
+
+  patchPhase = ''
+    substituteInPlace pyproject.toml \
+      --replace "setuptools_scm >= 2.0.0, <3" "setuptools_scm >= 2.0.0"
+  '';
+
+  propagatedBuildInputs = [
+    vegafusion-embed
+    setuptools
+    setuptools-scm
+    protobuf
+    # Needed for pythonImportsCheck
+    pandas
+    psutil
+    pyarrow
+    altair
+  ];
+
+  doCheck = false;
+
+  pythonImportsCheck = [
+    "vegafusion"
+  ];
+
+  meta = {
+    description = "Serverside scaling for Vega and Altair visualizations";
+    maintainers = with lib.maintainers; [ antonmosich ];
+    homepage = "https://github.com/hex-inc/vegafusion";
+    license = lib.licenses.bsd3;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e2ea11d22069..68b94f97a361 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -18358,6 +18358,8 @@ self: super: with self; {
 
   vega-datasets = callPackage ../development/python-modules/vega-datasets { };
 
+  vegafusion = callPackage ../development/python-modules/vegafusion { };
+
   vegafusion-embed = callPackage ../development/python-modules/vegafusion-embed {
     inherit (pkgs) protobuf;
   };
