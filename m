From: "John Titor" <50095635+JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] gummy: move to by-name
Date: Tue, 22 Oct 2024 11:41:56 +0000
Message-ID: <350466.patch.424872f4a1c9@nixpkgs.nixlore.dev>
In-Reply-To: <350466@nixpkgs.nixlore.dev>
References: <350466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350466/commits/424872f4a1c91a741d86ac9a9f80ccf9e15e61d8
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gu/gummy/package.nix | 79 +++++++++++++++++++++++++++++++
 pkgs/tools/misc/gummy/default.nix | 79 -------------------------------
 pkgs/top-level/all-packages.nix   |  2 -
 3 files changed, 79 insertions(+), 81 deletions(-)
 create mode 100644 pkgs/by-name/gu/gummy/package.nix
 delete mode 100644 pkgs/tools/misc/gummy/default.nix

diff --git a/pkgs/by-name/gu/gummy/package.nix b/pkgs/by-name/gu/gummy/package.nix
new file mode 100644
index 000000000000..628d5e9e7d16
--- /dev/null
+++ b/pkgs/by-name/gu/gummy/package.nix
@@ -0,0 +1,79 @@
+{ lib
+, stdenv
+, fetchFromGitea
+, testers
+, cmake
+, libX11
+, libXext
+, sdbus-cpp
+, udev
+, xcbutilimage
+, coreutils
+, cli11
+, ddcutil
+, fmt
+, nlohmann_json
+, spdlog
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "gummy";
+  version = "0.6.0";
+
+  src = fetchFromGitea {
+    domain = "codeberg.org";
+    owner = "fusco";
+    repo = "gummy";
+    rev = finalAttrs.version;
+    hash = "sha256-kATieFf+dEpcYgSEPoETacP7R+u2dOrg7rOhIkNQ1uE=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  buildInputs = [
+    cli11
+    ddcutil
+    fmt
+    libX11
+    libXext
+    nlohmann_json
+    sdbus-cpp
+    spdlog
+    udev
+    xcbutilimage
+  ];
+
+  cmakeFlags = [
+    "-DUDEV_DIR=${placeholder "out"}/lib/udev"
+    "-DUDEV_RULES_DIR=${placeholder "out"}/lib/udev/rules.d"
+  ];
+
+  # Fixes the "gummy start" command, without this it cannot find the binary.
+  # Setting this through cmake does not seem to work.
+  postPatch = ''
+    substituteInPlace gummyd/gummyd/api.cpp \
+      --replace "CMAKE_INSTALL_DAEMON_PATH" "\"${placeholder "out"}/libexec/gummyd\""
+  '';
+
+  preFixup = ''
+    substituteInPlace $out/lib/udev/rules.d/99-gummy.rules \
+      --replace "/bin/chmod" "${coreutils}/bin/chmod"
+
+    ln -s $out/libexec/gummyd $out/bin/gummyd
+  '';
+
+  passthru.tests.version = testers.testVersion { package = finalAttrs.finalPackage; };
+
+  meta = with lib; {
+    homepage = "https://codeberg.org/fusco/gummy";
+    description = "Brightness and temperature manager for X11";
+    longDescription = ''
+      CLI screen manager for X11 that allows automatic and manual brightness/temperature adjustments,
+      via backlight (currently only for embedded displays) and gamma. Multiple monitors are supported.
+    '';
+    license = licenses.gpl3Only;
+    maintainers = [ ];
+  };
+})
diff --git a/pkgs/tools/misc/gummy/default.nix b/pkgs/tools/misc/gummy/default.nix
deleted file mode 100644
index 628d5e9e7d16..000000000000
--- a/pkgs/tools/misc/gummy/default.nix
+++ /dev/null
@@ -1,79 +0,0 @@
-{ lib
-, stdenv
-, fetchFromGitea
-, testers
-, cmake
-, libX11
-, libXext
-, sdbus-cpp
-, udev
-, xcbutilimage
-, coreutils
-, cli11
-, ddcutil
-, fmt
-, nlohmann_json
-, spdlog
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "gummy";
-  version = "0.6.0";
-
-  src = fetchFromGitea {
-    domain = "codeberg.org";
-    owner = "fusco";
-    repo = "gummy";
-    rev = finalAttrs.version;
-    hash = "sha256-kATieFf+dEpcYgSEPoETacP7R+u2dOrg7rOhIkNQ1uE=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-  ];
-
-  buildInputs = [
-    cli11
-    ddcutil
-    fmt
-    libX11
-    libXext
-    nlohmann_json
-    sdbus-cpp
-    spdlog
-    udev
-    xcbutilimage
-  ];
-
-  cmakeFlags = [
-    "-DUDEV_DIR=${placeholder "out"}/lib/udev"
-    "-DUDEV_RULES_DIR=${placeholder "out"}/lib/udev/rules.d"
-  ];
-
-  # Fixes the "gummy start" command, without this it cannot find the binary.
-  # Setting this through cmake does not seem to work.
-  postPatch = ''
-    substituteInPlace gummyd/gummyd/api.cpp \
-      --replace "CMAKE_INSTALL_DAEMON_PATH" "\"${placeholder "out"}/libexec/gummyd\""
-  '';
-
-  preFixup = ''
-    substituteInPlace $out/lib/udev/rules.d/99-gummy.rules \
-      --replace "/bin/chmod" "${coreutils}/bin/chmod"
-
-    ln -s $out/libexec/gummyd $out/bin/gummyd
-  '';
-
-  passthru.tests.version = testers.testVersion { package = finalAttrs.finalPackage; };
-
-  meta = with lib; {
-    homepage = "https://codeberg.org/fusco/gummy";
-    description = "Brightness and temperature manager for X11";
-    longDescription = ''
-      CLI screen manager for X11 that allows automatic and manual brightness/temperature adjustments,
-      via backlight (currently only for embedded displays) and gamma. Multiple monitors are supported.
-    '';
-    license = licenses.gpl3Only;
-    maintainers = [ ];
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d7f8ed8d05a5..8d6e48cad8e3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -37081,8 +37081,6 @@ with pkgs;
 
   gummi = callPackage ../applications/misc/gummi { };
 
-  gummy = callPackage ../tools/misc/gummy { };
-
   hashpump = callPackage ../tools/misc/hashpump { };
 
   hck = callPackage ../tools/text/hck { };
