From: "Zhong Jianxin" <azuwis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 026/100] pianotrans: add missing resampy dependency
Date: Tue, 14 Nov 2023 04:22:53 +0000
Message-ID: <267356.patch.18fce08abc81@nixpkgs.nixlore.dev>
In-Reply-To: <267356@nixpkgs.nixlore.dev>
References: <267356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267356/commits/18fce08abc810c3408e0a39e748fa266ca4a406d
X-GitHub-Login: Schweber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

librosa 0.10 makes `resampy` optional, from https://librosa.org/doc/0.10.0/generated/librosa.resample.html:

> samplerate and resampy are not installed with librosa. To use samplerate or resampy, they should be installed manually
---
 .../applications/audio/pianotrans/default.nix | 38 ------------------
 pkgs/by-name/pi/pianotrans/package.nix        | 39 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 39 insertions(+), 40 deletions(-)
 delete mode 100644 pkgs/applications/audio/pianotrans/default.nix
 create mode 100644 pkgs/by-name/pi/pianotrans/package.nix

diff --git a/pkgs/applications/audio/pianotrans/default.nix b/pkgs/applications/audio/pianotrans/default.nix
deleted file mode 100644
index e5848de03dac..000000000000
--- a/pkgs/applications/audio/pianotrans/default.nix
+++ /dev/null
@@ -1,38 +0,0 @@
-{ lib
-, fetchFromGitHub
-, python3
-, ffmpeg
-}:
-
-python3.pkgs.buildPythonApplication rec {
-  pname = "pianotrans";
-  version = "1.0.1";
-  format = "setuptools";
-
-  src = fetchFromGitHub {
-    owner = "azuwis";
-    repo = pname;
-    rev = "v${version}";
-    hash = "sha256-gRbyUQmPtGvx5QKAyrmeJl0stp7hwLBWwjSbJajihdE=";
-  };
-
-  propagatedBuildInputs = with python3.pkgs; [
-    piano-transcription-inference
-    torch
-    tkinter
-  ];
-
-  # Project has no tests
-  doCheck = false;
-
-  makeWrapperArgs = [
-    ''--prefix PATH : "${lib.makeBinPath [ ffmpeg ]}"''
-  ];
-
-  meta = with lib; {
-    description = "Simple GUI for ByteDance's Piano Transcription with Pedals";
-    homepage = "https://github.com/azuwis/pianotrans";
-    license = licenses.mit;
-    maintainers = with maintainers; [ azuwis ];
-  };
-}
diff --git a/pkgs/by-name/pi/pianotrans/package.nix b/pkgs/by-name/pi/pianotrans/package.nix
new file mode 100644
index 000000000000..1c493bc87c68
--- /dev/null
+++ b/pkgs/by-name/pi/pianotrans/package.nix
@@ -0,0 +1,39 @@
+{ lib
+, fetchFromGitHub
+, python3
+, ffmpeg
+}:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "pianotrans";
+  version = "1.0.1";
+  format = "setuptools";
+
+  src = fetchFromGitHub {
+    owner = "azuwis";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-gRbyUQmPtGvx5QKAyrmeJl0stp7hwLBWwjSbJajihdE=";
+  };
+
+  propagatedBuildInputs = with python3.pkgs; [
+    piano-transcription-inference
+    resampy
+    tkinter
+    torch
+  ];
+
+  # Project has no tests
+  doCheck = false;
+
+  makeWrapperArgs = [
+    ''--prefix PATH : "${lib.makeBinPath [ ffmpeg ]}"''
+  ];
+
+  meta = with lib; {
+    description = "Simple GUI for ByteDance's Piano Transcription with Pedals";
+    homepage = "https://github.com/azuwis/pianotrans";
+    license = licenses.mit;
+    maintainers = with maintainers; [ azuwis ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 93d218bf9f39..8d5167c86942 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -34697,8 +34697,6 @@ with pkgs;
 
   pianoteq = callPackage ../applications/audio/pianoteq { };
 
-  pianotrans = callPackage ../applications/audio/pianotrans { };
-
   picard = callPackage ../applications/audio/picard { };
 
   picocom = callPackage ../tools/misc/picocom {
