From: "pxlman" <agxgv7573@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/12] xfox: init at 1.0.0
Date: Tue, 15 Jul 2025 18:28:08 +0000
Message-ID: <425528.patch.4f70d72ba504@nixpkgs.nixlore.dev>
In-Reply-To: <425528@nixpkgs.nixlore.dev>
References: <425528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425528/commits/4f70d72ba5044a5b2ac96b6956bb39421705b44d
X-GitHub-Login: pxlman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xf/xfox/default.nix | 32 ++++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix  |  2 ++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/by-name/xf/xfox/default.nix

diff --git a/pkgs/by-name/xf/xfox/default.nix b/pkgs/by-name/xf/xfox/default.nix
new file mode 100644
index 000000000000..4e3dc161a0d1
--- /dev/null
+++ b/pkgs/by-name/xf/xfox/default.nix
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
+    description = "A tool to remap gamepads to act as a virtual xbox gamepad.";
+    homepage = "https://github.com/pxlman/xfox";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      pxlman
+    ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1f6cde488533..5d6af98c7025 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15220,6 +15220,8 @@ with pkgs;
 
   xfce = recurseIntoAttrs (callPackage ../desktops/xfce { });
 
+  xfox = callPackage ../by-name/xf/xfox { };
+
   plasma-applet-volumewin7mixer =
     libsForQt5.callPackage ../applications/misc/plasma-applet-volumewin7mixer
       { };
