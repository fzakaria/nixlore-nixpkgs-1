From: "undefined" <i@undefined.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.wolframclient: init at 1.4.0
Date: Wed, 02 Apr 2025 17:34:21 +0000
Message-ID: <395540.patch.74267626a6a8@nixpkgs.nixlore.dev>
In-Reply-To: <395540@nixpkgs.nixlore.dev>
References: <395540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395540/commits/74267626a6a8774e44b8b6cbcfcdce07507d0879
X-GitHub-Login: undefined-moe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/wolframclient/default.nix  | 32 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/development/python-modules/wolframclient/default.nix

diff --git a/pkgs/development/python-modules/wolframclient/default.nix b/pkgs/development/python-modules/wolframclient/default.nix
new file mode 100644
index 000000000000..87a86cf440b8
--- /dev/null
+++ b/pkgs/development/python-modules/wolframclient/default.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+
+  # build-system
+  oauthlib,
+  pyzmq,
+}:
+
+buildPythonPackage rec {
+  pname = "wolframclient";
+  version = "1.4.0";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-WfHwpxJX+nnERMyUiQl/504seJAVfyUqlhzqQG4X6fs=";
+  };
+
+  propagatedBuildInputs = [
+    oauthlib
+    pyzmq
+  ];
+  pythonImportsCheck = [ "wolframclient" ];
+
+  meta = with lib; {
+    maintainers = with maintainers; [ undefined-moe ];
+    description = "A Python library with various tools to interact with the Wolfram Language and the Wolfram Cloud.";
+    homepage = "https://reference.wolfram.com/language/WolframClientForPython/";
+    license = with licenses; [ mit ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f1d6ddb041a0..d356119b7532 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -18796,6 +18796,8 @@ self: super: with self; {
 
   wolf-comm = callPackage ../development/python-modules/wolf-comm { };
 
+  wolframclient = callPackage ../development/python-modules/wolframclient { };
+
   woob = callPackage ../development/python-modules/woob { };
 
   woodblock = callPackage ../development/python-modules/woodblock { };
