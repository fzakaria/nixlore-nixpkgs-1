From: "pxlman" <agxgv7573@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/12] xfox: update the package to the new PR structure
Date: Tue, 15 Jul 2025 18:28:10 +0000
Message-ID: <425528.patch.daacf34ef32d@nixpkgs.nixlore.dev>
In-Reply-To: <425528@nixpkgs.nixlore.dev>
References: <425528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425528/commits/daacf34ef32d284bd33801f0ad72ad256962bc8b
X-GitHub-Login: pxlman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xf/xfox/default.nix | 32 --------------------------------
 pkgs/by-name/xf/xfox/package.nix | 32 ++++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix  |  2 +-
 3 files changed, 33 insertions(+), 33 deletions(-)
 delete mode 100644 pkgs/by-name/xf/xfox/default.nix
 create mode 100644 pkgs/by-name/xf/xfox/package.nix

diff --git a/pkgs/by-name/xf/xfox/default.nix b/pkgs/by-name/xf/xfox/default.nix
deleted file mode 100644
index 4e3dc161a0d1..000000000000
--- a/pkgs/by-name/xf/xfox/default.nix
+++ /dev/null
@@ -1,32 +0,0 @@
-{
-  python3Packages,
-  fetchFromGitHub,
-  lib,
-}:
-python3Packages.buildPythonApplication rec {
-  pname = "xfox";
-  version = "1.0.0";
-  pyproject = true;
-  src = fetchFromGitHub rec {
-    owner = "pxlman";
-    repo = "xfox";
-    rev = "v1.0.0";
-    sha256 = "sha256-gbcJ02ZaPqiCo0VHnVOYzrWR00dQXgKavFTgP+6rS34=";
-  };
-  propagatedBuildInputs = [
-    python3Packages.evdev
-    python3Packages.libevdev
-    python3Packages.setuptools
-  ];
-  postPatch = ''
-    substituteInPlace setup.py --replace "evdev-binary" "evdev"
-      '';
-    meta = {
-    description = "A tool to remap gamepads to act as a virtual xbox gamepad.";
-    homepage = "https://github.com/pxlman/xfox";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [
-      pxlman
-    ];
-  };
-}
diff --git a/pkgs/by-name/xf/xfox/package.nix b/pkgs/by-name/xf/xfox/package.nix
new file mode 100644
index 000000000000..e2f3fdc41501
--- /dev/null
+++ b/pkgs/by-name/xf/xfox/package.nix
@@ -0,0 +1,32 @@
+{
+  python3Packages,
+  fetchFromGitHub,
+  lib,
+}:
+python3Packages.buildPythonApplication rec {
+  pname = "xfox";
+  version = "1.0.0";
+  pyproject = true;
+  src = fetchFromGitHub rec {
+    owner = "pxlman";
+    repo = "xfox";
+    rev = "v1.0.0";
+    sha256 = "sha256-gbcJ02ZaPqiCo0VHnVOYzrWR00dQXgKavFTgP+6rS34=";
+  };
+  propagatedBuildInputs = [
+    python3Packages.evdev
+    python3Packages.libevdev
+    python3Packages.setuptools
+  ];
+  postPatch = ''
+    substituteInPlace setup.py --replace "evdev-binary" "evdev"
+      '';
+    meta = {
+    description = "Tool to remap gamepads to act as a virtual xbox gamepad.";
+    homepage = "https://github.com/pxlman/xfox";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      pxlman
+    ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5d6af98c7025..9d132b0a4fa4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15220,7 +15220,7 @@ with pkgs;
 
   xfce = recurseIntoAttrs (callPackage ../desktops/xfce { });
 
-  xfox = callPackage ../by-name/xf/xfox { };
+  # xfox = callPackage ../by-name/xf/xfox { };
 
   plasma-applet-volumewin7mixer =
     libsForQt5.callPackage ../applications/misc/plasma-applet-volumewin7mixer
