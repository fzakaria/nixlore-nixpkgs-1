From: "Leah Amelia Chen" <hi@pluie.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] quicktile: init at 0.4.0
Date: Sun, 10 Nov 2024 21:35:32 +0000
Message-ID: <355076.patch.63c9f31c7e9c@nixpkgs.nixlore.dev>
In-Reply-To: <355076@nixpkgs.nixlore.dev>
References: <355076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355076/commits/63c9f31c7e9cd7d9a91b5835fccc02869e35004a
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qu/quicktile/package.nix | 64 +++++++++++++++++++++++++++
 1 file changed, 64 insertions(+)
 create mode 100644 pkgs/by-name/qu/quicktile/package.nix

diff --git a/pkgs/by-name/qu/quicktile/package.nix b/pkgs/by-name/qu/quicktile/package.nix
new file mode 100644
index 000000000000..0b458ef1ce9d
--- /dev/null
+++ b/pkgs/by-name/qu/quicktile/package.nix
@@ -0,0 +1,64 @@
+{
+  lib,
+  python3,
+  fetchFromGitHub,
+  wrapGAppsHook3,
+  gobject-introspection,
+  libwnck,
+  gtk3,
+  nix-update-script,
+}:
+let
+  version = "0.4.0";
+in
+python3.pkgs.buildPythonApplication {
+  pname = "quicktile";
+  inherit version;
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "ssokolow";
+    repo = "quicktile";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-YDTIjjRpMopVnI7CvtfvMPzdCPRfDEn/zS18niWe58g=";
+  };
+
+  build-system = with python3.pkgs; [ setuptools ];
+
+  nativeBuildInputs = [
+    wrapGAppsHook3
+    gobject-introspection
+  ];
+
+  buildInputs = [
+    libwnck
+    gtk3
+  ];
+
+  dependencies = with python3.pkgs; [
+    pygobject3
+    xlib
+    dbus-python
+  ];
+
+  pythonImportsCheck = [ "quicktile" ];
+
+  nativeCheckInputs = with python3.pkgs; [
+    pytestCheckHook
+    distutils
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Keyboard-driven Window Tiling for your existing X11 window manager";
+    homepage = "https://ssokolow.com/quicktile/";
+    changelog = "https://github.com/ssokolow/quicktile/blob/v${version}/ChangeLog";
+    license = with lib.licenses; [ gpl2Plus ];
+    # Darwin support is not officially supported so use at your own risk
+    # https://ssokolow.com/quicktile/faq.html#does-quicktile-run-on-macos
+    platforms = with lib.platforms; linux ++ darwin;
+    maintainers = with lib.maintainers; [ pluiedev ];
+    mainProgram = "quicktile";
+  };
+}
