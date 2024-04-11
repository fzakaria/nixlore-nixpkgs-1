From: "Sergei Shilovsky" <sshilovsky@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.vosk 0.3.45
Date: Thu, 11 Apr 2024 11:16:32 +0000
Message-ID: <303328.patch.2ee8e973db8d@nixpkgs.nixlore.dev>
In-Reply-To: <303328@nixpkgs.nixlore.dev>
References: <303328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303328/commits/2ee8e973db8dd7854dd8132a50195552a738d53a
X-GitHub-Login: sshilovsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/vosk/default.nix           | 37 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/development/python-modules/vosk/default.nix

diff --git a/pkgs/development/python-modules/vosk/default.nix b/pkgs/development/python-modules/vosk/default.nix
new file mode 100644
index 000000000000..ef16402cd96a
--- /dev/null
+++ b/pkgs/development/python-modules/vosk/default.nix
@@ -0,0 +1,37 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, srt
+, requests
+, tqdm
+, websockets
+}:
+
+buildPythonPackage rec {
+  pname = "vosk";
+  version = "0.3.45";
+  format = "wheel";
+
+  src = fetchPypi {
+    inherit pname version format;
+    python = "py3";
+    dist = "py3";
+    platform = "manylinux_2_12_x86_64.manylinux2010_x86_64";
+
+    hash = "sha256-JeAlCTxDmdcnj1Q1aO2MxUYKw6S/SMI2c6zh4l0mYZ8=";
+  };
+
+  propagatedBuildInputs = [
+    srt
+    requests
+    tqdm
+    websockets
+  ];
+
+  meta = with lib; {
+    description = "Offline open source speech recognition toolkit";
+    mainProgram = "vosk-transcriber";
+    homepage = "https://alphacephei.com/vosk/";
+    license = licenses.asl20;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d9a6001945e9..d073208cbac6 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16524,6 +16524,8 @@ self: super: with self; {
 
   volvooncall = callPackage ../development/python-modules/volvooncall { };
 
+  vosk = callPackage ../development/python-modules/vosk { };
+
   vowpalwabbit = callPackage ../development/python-modules/vowpalwabbit { };
 
   vpk = callPackage ../development/python-modules/vpk { };
