From: "Majiir Paktu" <majiir@nabaal.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] streamdeck-ui: 3.1.0 -> 4.0.0
Date: Mon, 20 Nov 2023 01:42:54 +0000
Message-ID: <268616.patch.2649fef0450d@nixpkgs.nixlore.dev>
In-Reply-To: <268616@nixpkgs.nixlore.dev>
References: <268616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268616/commits/2649fef0450d30f96969ab14b24d4b4570be4416
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/streamdeck-ui/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/streamdeck-ui/default.nix b/pkgs/applications/misc/streamdeck-ui/default.nix
index f46be1a24324..6c6075bd32c3 100644
--- a/pkgs/applications/misc/streamdeck-ui/default.nix
+++ b/pkgs/applications/misc/streamdeck-ui/default.nix
@@ -11,13 +11,13 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "streamdeck-ui";
-  version = "3.1.0";
+  version = "4.0.0";
 
   src = fetchFromGitHub {
     repo = "streamdeck-linux-gui";
     owner = "streamdeck-linux-gui";
     rev = "v${version}";
-    sha256 = "sha256-AIE9j022L4WSlHBAu3TT5uE4Ilgk/jYSmU03K8Hs8xY=";
+    sha256 = "sha256-az00iCLWMLd9YsdSZoVDB6UQIHVEln+gkf84hmUlqFY=";
   };
 
   patches = [
@@ -78,6 +78,7 @@ python3Packages.buildPythonApplication rec {
     setuptools
     filetype
     cairosvg
+    importlib-metadata
     pillow
     pynput
     pyside6
@@ -90,9 +91,12 @@ python3Packages.buildPythonApplication rec {
   nativeCheckInputs = [
     xvfb-run
     python3Packages.pytest
+    python3Packages.pytest-mock
+    python3Packages.pytest-qt
   ];
 
   checkPhase = ''
+    export HOME=$(pwd)
     xvfb-run pytest tests
   '';
 
