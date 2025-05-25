From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] rofi-rbw: move to pkgs/by-name
Date: Sun, 25 May 2025 08:24:06 +0000
Message-ID: <410737.patch.270d0275c2bb@nixpkgs.nixlore.dev>
In-Reply-To: <410737@nixpkgs.nixlore.dev>
References: <410737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410737/commits/270d0275c2bb3aeb0f26df1c8b1be3c9e837cbe8
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/rofi-rbw/default.nix  | 81 --------------------
 pkgs/by-name/ro/rofi-rbw-wayland/package.nix |  4 +
 pkgs/by-name/ro/rofi-rbw-x11/package.nix     |  4 +
 pkgs/by-name/ro/rofi-rbw/package.nix         | 81 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              | 13 ----
 5 files changed, 89 insertions(+), 94 deletions(-)
 delete mode 100644 pkgs/applications/misc/rofi-rbw/default.nix
 create mode 100644 pkgs/by-name/ro/rofi-rbw-wayland/package.nix
 create mode 100644 pkgs/by-name/ro/rofi-rbw-x11/package.nix
 create mode 100644 pkgs/by-name/ro/rofi-rbw/package.nix

diff --git a/pkgs/applications/misc/rofi-rbw/default.nix b/pkgs/applications/misc/rofi-rbw/default.nix
deleted file mode 100644
index 13f9e91244e5..000000000000
--- a/pkgs/applications/misc/rofi-rbw/default.nix
+++ /dev/null
@@ -1,81 +0,0 @@
-{
-  lib,
-  buildPythonApplication,
-  fetchFromGitHub,
-  configargparse,
-  hatchling,
-  rbw,
-
-  waylandSupport ? false,
-  wl-clipboard,
-  wtype,
-
-  x11Support ? false,
-  xclip,
-  xdotool,
-}:
-
-buildPythonApplication rec {
-  pname = "rofi-rbw";
-  version = "1.5.1";
-  format = "pyproject";
-
-  src = fetchFromGitHub {
-    owner = "fdw";
-    repo = "rofi-rbw";
-    tag = version;
-    hash = "sha256-Qdbz3UjWMCuJUzR6UMt/apt+OjMAr2U7uMtv9wxEZKE=";
-  };
-
-  nativeBuildInputs = [
-    hatchling
-  ];
-
-  buildInputs = [
-    rbw
-  ]
-  ++ lib.optionals waylandSupport [
-    wl-clipboard
-    wtype
-  ]
-  ++ lib.optionals x11Support [
-    xclip
-    xdotool
-  ];
-
-  propagatedBuildInputs = [ configargparse ];
-
-  pythonImportsCheck = [ "rofi_rbw" ];
-
-  wrapper_paths = [
-    rbw
-  ]
-  ++ lib.optionals waylandSupport [
-    wl-clipboard
-    wtype
-  ]
-  ++ lib.optionals x11Support [
-    xclip
-    xdotool
-  ];
-
-  wrapper_flags =
-    lib.optionalString waylandSupport "--typer wtype --clipboarder wl-copy"
-    + lib.optionalString x11Support "--typer xdotool --clipboarder xclip";
-
-  preFixup = ''
-    makeWrapperArgs+=(--prefix PATH : ${lib.makeBinPath wrapper_paths} --add-flags "${wrapper_flags}")
-  '';
-
-  meta = with lib; {
-    description = "Rofi frontend for Bitwarden";
-    homepage = "https://github.com/fdw/rofi-rbw";
-    license = licenses.mit;
-    maintainers = with maintainers; [
-      equirosa
-      dit7ya
-    ];
-    platforms = platforms.linux;
-    mainProgram = "rofi-rbw";
-  };
-}
diff --git a/pkgs/by-name/ro/rofi-rbw-wayland/package.nix b/pkgs/by-name/ro/rofi-rbw-wayland/package.nix
new file mode 100644
index 000000000000..df14e2c5f67c
--- /dev/null
+++ b/pkgs/by-name/ro/rofi-rbw-wayland/package.nix
@@ -0,0 +1,4 @@
+{ rofi-rbw }:
+rofi-rbw.override {
+  waylandSupport = true;
+}
diff --git a/pkgs/by-name/ro/rofi-rbw-x11/package.nix b/pkgs/by-name/ro/rofi-rbw-x11/package.nix
new file mode 100644
index 000000000000..80ef776daa51
--- /dev/null
+++ b/pkgs/by-name/ro/rofi-rbw-x11/package.nix
@@ -0,0 +1,4 @@
+{ rofi-rbw }:
+rofi-rbw.override {
+  x11Support = true;
+}
diff --git a/pkgs/by-name/ro/rofi-rbw/package.nix b/pkgs/by-name/ro/rofi-rbw/package.nix
new file mode 100644
index 000000000000..54b65be783fe
--- /dev/null
+++ b/pkgs/by-name/ro/rofi-rbw/package.nix
@@ -0,0 +1,81 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  rbw,
+
+  waylandSupport ? false,
+  wl-clipboard,
+  wtype,
+
+  x11Support ? false,
+  xclip,
+  xdotool,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "rofi-rbw";
+  version = "1.5.1";
+  format = "pyproject";
+
+  src = fetchFromGitHub {
+    owner = "fdw";
+    repo = "rofi-rbw";
+    tag = version;
+    hash = "sha256-Qdbz3UjWMCuJUzR6UMt/apt+OjMAr2U7uMtv9wxEZKE=";
+  };
+
+  nativeBuildInputs = [
+    python3Packages.hatchling
+  ];
+
+  buildInputs = [
+    rbw
+  ]
+  ++ lib.optionals waylandSupport [
+    wl-clipboard
+    wtype
+  ]
+  ++ lib.optionals x11Support [
+    xclip
+    xdotool
+  ];
+
+  propagatedBuildInputs = [
+    python3Packages.configargparse
+  ];
+
+  pythonImportsCheck = [ "rofi_rbw" ];
+
+  wrapper_paths = [
+    rbw
+  ]
+  ++ lib.optionals waylandSupport [
+    wl-clipboard
+    wtype
+  ]
+  ++ lib.optionals x11Support [
+    xclip
+    xdotool
+  ];
+
+  wrapper_flags =
+    lib.optionalString waylandSupport "--typer wtype --clipboarder wl-copy"
+    + lib.optionalString x11Support "--typer xdotool --clipboarder xclip";
+
+  preFixup = ''
+    makeWrapperArgs+=(--prefix PATH : ${lib.makeBinPath wrapper_paths} --add-flags "${wrapper_flags}")
+  '';
+
+  meta = with lib; {
+    description = "Rofi frontend for Bitwarden";
+    homepage = "https://github.com/fdw/rofi-rbw";
+    license = licenses.mit;
+    maintainers = with maintainers; [
+      equirosa
+      dit7ya
+    ];
+    platforms = platforms.linux;
+    mainProgram = "rofi-rbw";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3b48eb8809a3..4e0df15c2457 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11839,19 +11839,6 @@ with pkgs;
 
   rofi-emoji = (callPackage ../applications/misc/rofi-emoji { }).v3;
 
-  rofi-rbw = python3Packages.callPackage ../applications/misc/rofi-rbw {
-    waylandSupport = false;
-    x11Support = false;
-  };
-
-  rofi-rbw-wayland = python3Packages.callPackage ../applications/misc/rofi-rbw {
-    waylandSupport = true;
-  };
-
-  rofi-rbw-x11 = python3Packages.callPackage ../applications/misc/rofi-rbw {
-    x11Support = true;
-  };
-
   # a somewhat more maintained fork of ympd
   memento = qt6Packages.callPackage ../applications/video/memento { };
 
