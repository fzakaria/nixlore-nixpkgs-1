From: "Lan Tian" <xuyh0120@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.edge-tts: init at 7.0.0
Date: Tue, 10 Dec 2024 05:11:08 +0000
Message-ID: <363824.patch.9a4b8ac4d79e@nixpkgs.nixlore.dev>
In-Reply-To: <363824@nixpkgs.nixlore.dev>
References: <363824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363824/commits/9a4b8ac4d79e268a7b1f236b44fbd9f6749d29e6
X-GitHub-Login: xddxdd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/edge-tts/default.nix       | 44 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/development/python-modules/edge-tts/default.nix

diff --git a/pkgs/development/python-modules/edge-tts/default.nix b/pkgs/development/python-modules/edge-tts/default.nix
new file mode 100644
index 000000000000..e00fdb4aec83
--- /dev/null
+++ b/pkgs/development/python-modules/edge-tts/default.nix
@@ -0,0 +1,44 @@
+{
+  fetchFromGitHub,
+  lib,
+  buildPythonPackage,
+  python3Packages,
+  # Dependencies
+  aiohttp,
+  certifi,
+  srt,
+  tabulate,
+  typing-extensions,
+}:
+buildPythonPackage rec {
+  pname = "edge-tts";
+  version = "7.0.0";
+  src = fetchFromGitHub {
+    owner = "rany2";
+    repo = "edge-tts";
+    tag = version;
+    hash = "sha256-TwBSEePVFYTvdueunTrFtZd96tp2P/he7+1cmIk2dy8=";
+  };
+
+  build-system = with python3Packages; [ setuptools ];
+  dependencies = [
+    aiohttp
+    certifi
+    srt
+    tabulate
+    typing-extensions
+  ];
+
+  pythonImportsCheck = [
+    "edge_tts"
+    "edge_playback"
+  ];
+
+  meta = {
+    mainProgram = "edge-tts";
+    maintainers = with lib.maintainers; [ xddxdd ];
+    description = "Use Microsoft Edge's online text-to-speech service from Python WITHOUT needing Microsoft Edge or Windows or an API key";
+    homepage = "https://github.com/rany2/edge-tts";
+    license = with lib.licenses; [ lgpl3Only ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index cd113d17b676..44d01b66f59b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4115,6 +4115,8 @@ self: super: with self; {
 
   edalize = callPackage ../development/python-modules/edalize { };
 
+  edge-tts = callPackage ../development/python-modules/edge-tts { };
+
   editables = callPackage ../development/python-modules/editables { };
 
   editdistance = callPackage ../development/python-modules/editdistance { };
