From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.thinqconnect: init at 0.9.7-unstable-2024-09-09
Date: Tue, 10 Sep 2024 09:19:44 +0000
Message-ID: <340961.patch.e2ad70f282c4@nixpkgs.nixlore.dev>
In-Reply-To: <340961@nixpkgs.nixlore.dev>
References: <340961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340961/commits/e2ad70f282c44765658d9601e5f1dc2249d9479b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Module to interacting with the LG ThinQ Connect Open API

https://github.com/thinq-connect/pythinqconnect
---
 .../python-modules/thinqconnect/default.nix   | 46 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 48 insertions(+)
 create mode 100644 pkgs/development/python-modules/thinqconnect/default.nix

diff --git a/pkgs/development/python-modules/thinqconnect/default.nix b/pkgs/development/python-modules/thinqconnect/default.nix
new file mode 100644
index 000000000000..0b269d0ff3d7
--- /dev/null
+++ b/pkgs/development/python-modules/thinqconnect/default.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  aiohttp,
+  awsiotsdk,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pyopenssl,
+  pythonOlder,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "pythinqconnect";
+  version = "0.9.7-unstable-2024-09-09";
+  pyproject = true;
+
+  disabled = pythonOlder "3.10";
+
+  src = fetchFromGitHub {
+    owner = "thinq-connect";
+    repo = "pythinqconnect";
+    # https://github.com/thinq-connect/pythinqconnect/issues/1
+    rev = "39d535a2a5d1067a110eea37ae92002d0793b7e9";
+    hash = "sha256-+nQAUqg5rB2eJgPBJJR8NsQ1O2Wb4UsbBQVPir1jyAU=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    aiohttp
+    awsiotsdk
+    pyopenssl
+  ];
+
+  # Module has no tests
+  doCheck = false;
+
+  pythonImportsCheck = [ "thinqconnect" ];
+
+  meta = {
+    description = "Module to interacting with the LG ThinQ Connect Open API";
+    homepage = "https://github.com/thinq-connect/pythinqconnect";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6312d8dfd2db..5b67720f4067 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15409,6 +15409,8 @@ self: super: with self; {
     inherit (pkgs.darwin.apple_sdk.frameworks) Accelerate CoreFoundation CoreGraphics CoreVideo;
   };
 
+  thinqconnect = callPackage ../development/python-modules/thinqconnect { };
+
   thorlabspm100 = callPackage ../development/python-modules/thorlabspm100 { };
 
   threadloop = callPackage ../development/python-modules/threadloop { };
