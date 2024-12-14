From: "Lan Tian" <xuyh0120@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/13] python3Packages.silero-vad: init at 5.1.2
Date: Sat, 14 Dec 2024 08:52:45 +0000
Message-ID: <365139.patch.182fa6c955d4@nixpkgs.nixlore.dev>
In-Reply-To: <365139@nixpkgs.nixlore.dev>
References: <365139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365139/commits/182fa6c955d4b97f6ff352dab71185322fb304a6
X-GitHub-Login: xddxdd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/silero-vad/default.nix     | 41 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/development/python-modules/silero-vad/default.nix

diff --git a/pkgs/development/python-modules/silero-vad/default.nix b/pkgs/development/python-modules/silero-vad/default.nix
new file mode 100644
index 000000000000..a0ac202378f4
--- /dev/null
+++ b/pkgs/development/python-modules/silero-vad/default.nix
@@ -0,0 +1,41 @@
+{
+  fetchFromGitHub,
+  lib,
+  buildPythonPackage,
+  # Dependencies
+  hatchling,
+  onnxruntime,
+  torch,
+  torchaudio,
+}:
+buildPythonPackage rec {
+  pname = "silero-vad";
+  version = "5.1.2";
+  src = fetchFromGitHub {
+    owner = "snakers4";
+    repo = "silero-vad";
+    tag = "v${version}";
+    hash = "sha256-XdETFa2nZyze3KtnGyPJXbRNHy0aFRBsKDzcWxaUYlo=";
+  };
+
+  pyproject = true;
+
+  pythonRelaxDeps = true;
+
+  propagatedBuildInputs = [
+    hatchling
+    onnxruntime
+    torch
+    torchaudio
+  ];
+
+  # onnxruntime may fail to start in sandbox, disable check if onnxruntime does too
+  pythonImportsCheck = lib.optionals onnxruntime.doCheck [ "silero_vad" ];
+
+  meta = {
+    maintainers = with lib.maintainers; [ xddxdd ];
+    description = "Pre-trained enterprise-grade Voice Activity Detector";
+    homepage = "https://github.com/snakers4/silero-vad";
+    license = with lib.licenses; [ mit ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 8d294fe4858d..cf9e9a43204f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14673,6 +14673,8 @@ self: super: with self; {
 
   sigtools = callPackage ../development/python-modules/sigtools { };
 
+  silero-vad = callPackage ../development/python-modules/silero-vad { };
+
   simanneal = callPackage ../development/python-modules/simanneal { };
 
   simber = callPackage ../development/python-modules/simber { };
