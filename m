From: "Florian Agbuya" <fa@m-labs.ph>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.nidaqmx: 0.5.7 -> 1.0.2
Date: Tue, 17 Dec 2024 03:03:45 +0000
Message-ID: <365770.patch.9fbf9659d6c7@nixpkgs.nixlore.dev>
In-Reply-To: <365770@nixpkgs.nixlore.dev>
References: <365770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365770/commits/9fbf9659d6c7c031c629e10e5dcd670157ca4311
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 2abceb3ac64f22a1e8c0ae7532ed6986b0109bf3)
---
 .../python-modules/nidaqmx/default.nix        | 89 +++++++++++++------
 1 file changed, 60 insertions(+), 29 deletions(-)

diff --git a/pkgs/development/python-modules/nidaqmx/default.nix b/pkgs/development/python-modules/nidaqmx/default.nix
index c7efc2f3fb12..239b2b6f6e46 100644
--- a/pkgs/development/python-modules/nidaqmx/default.nix
+++ b/pkgs/development/python-modules/nidaqmx/default.nix
@@ -1,54 +1,85 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
   fetchFromGitHub,
-  six,
+  poetry-core,
+  pythonOlder,
   numpy,
-  pytestCheckHook,
-  pykka,
-  pythonAtLeast,
+  deprecation,
+  hightime,
+  tzlocal,
+  python-decouple,
+  click,
+  distro,
+  requests,
+  sphinx,
+  sphinx-rtd-theme,
+  grpcio,
+  protobuf,
+  toml,
 }:
 
-# Note we currently do not patch the path to the drivers
-# because those are not available in Nixpkgs.
-# https://github.com/NixOS/nixpkgs/pull/74980
-
 buildPythonPackage rec {
   pname = "nidaqmx";
-  version = src.rev;
-  format = "setuptools";
-
-  # 3.10 is not supported, upstream inactive
-  disabled = pythonAtLeast "3.10";
+  version = "1.0.2";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ni";
     repo = "nidaqmx-python";
-    rev = "0.5.7";
-    sha256 = "19m9p99qvdmvvqbwmqrqm6b50x7czgrj07gdsxbbgw04shf5bhrs";
+    rev = "${version}";
+    hash = "sha256-rf5cGq3Iv6ucURSUFuFANQzaGeufBZ+adjKlg4B5DRY=";
   };
 
-  propagatedBuildInputs = [
-    numpy
-    six
-  ];
+  disabled = pythonOlder "3.8";
+
+  build-system = [ poetry-core ];
 
-  nativeCheckInputs = [
-    pytestCheckHook
-    pykka
-  ];
+  prePatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail 'poetry.masonry.api' 'poetry.core.masonry.api'
 
-  dontUseSetuptoolsCheck = true;
+    substituteInPlace pyproject.toml \
+      --replace-fail '["poetry>=1.2"]' '["poetry-core>=1.0.0"]'
+  '';
+
+  dependencies =
+    [
+      numpy
+      deprecation
+      hightime
+      tzlocal
+      python-decouple
+      click
+      requests
+    ]
+    ++ lib.optionals stdenv.isLinux [
+      distro
+    ];
+
+  passthru.optional-dependencies = {
+    docs = [
+      sphinx
+      sphinx-rtd-theme
+      toml
+    ];
+    grpc = [
+      grpcio
+      protobuf
+    ];
+  };
 
-  # Older pytest is needed
-  # https://github.com/ni/nidaqmx-python/issues/80
-  # Fixture "x_series_device" called directly. Fixtures are not meant to be called directly
+  # Tests require hardware
   doCheck = false;
 
-  pythonImportsCheck = [ "nidaqmx.task" ];
+  pythonImportsCheck = [ "nidaqmx" ];
 
   meta = {
+    changelog = "https://github.com/ni/nidaqmx-python/releases/tag/v${version}";
     description = "API for interacting with the NI-DAQmx driver";
-    license = [ lib.licenses.mit ];
+    homepage = "https://github.com/ni/nidaqmx-python";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fsagbuya ];
   };
 }
