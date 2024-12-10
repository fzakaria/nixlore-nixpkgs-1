From: "Lan Tian" <xuyh0120@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.piper-tts: init at 2023.11.14-2
Date: Tue, 10 Dec 2024 05:23:26 +0000
Message-ID: <363829.patch.403e6649c445@nixpkgs.nixlore.dev>
In-Reply-To: <363829@nixpkgs.nixlore.dev>
References: <363829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363829/commits/403e6649c445c297bb39cabdb8ea682b71d8cde6
X-GitHub-Login: xddxdd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/piper-tts/default.nix      | 27 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 +++
 2 files changed, 31 insertions(+)
 create mode 100644 pkgs/development/python-modules/piper-tts/default.nix

diff --git a/pkgs/development/python-modules/piper-tts/default.nix b/pkgs/development/python-modules/piper-tts/default.nix
new file mode 100644
index 000000000000..2d3b55515c14
--- /dev/null
+++ b/pkgs/development/python-modules/piper-tts/default.nix
@@ -0,0 +1,27 @@
+{
+  piper-tts-native,
+  lib,
+  buildPythonPackage,
+  piper-phonemize,
+  onnxruntime,
+}:
+buildPythonPackage rec {
+  inherit (piper-tts-native) pname version src;
+  sourceRoot = "source/src/python_run";
+
+  propagatedBuildInputs = [
+    piper-phonemize
+    onnxruntime
+  ];
+
+  pythonImportsCheck = [
+    "piper"
+  ];
+
+  meta = {
+    mainProgram = "piper";
+    maintainers = with lib.maintainers; [ xddxdd ];
+    description = "Python component for piper-tts";
+    inherit (piper-tts-native.meta) homepage license;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 58292dbd7085..fc8363236ce6 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10334,6 +10334,10 @@ self: super: with self; {
     piper-phonemize-native = pkgs.piper-phonemize;
   };
 
+  piper-tts = callPackage ../development/python-modules/piper-tts {
+    piper-tts-native = pkgs.piper-tts;
+  };
+
   pip-api = callPackage ../development/python-modules/pip-api { };
 
   pip-chill = callPackage ../development/python-modules/pip-chill { };
