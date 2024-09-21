From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] scrcpy: 2.5 -> 2.6; migrate to pkgs/by-name
Date: Sat, 21 Sep 2024 16:43:04 +0000
Message-ID: <343537.patch.5a3383102b99@nixpkgs.nixlore.dev>
In-Reply-To: <343537@nixpkgs.nixlore.dev>
References: <343537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343537/commits/5a3383102b998324f3049067938f8582fbfc30b9
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit abbda0a917257bf07059ef0935a1336c8e2fb296)
---
 pkgs/by-name/sc/scrcpy/package.nix | 79 ++++++++++++++++++++++++++++++
 pkgs/misc/scrcpy/default.nix       | 79 ------------------------------
 pkgs/top-level/all-packages.nix    |  2 -
 3 files changed, 79 insertions(+), 81 deletions(-)
 create mode 100644 pkgs/by-name/sc/scrcpy/package.nix
 delete mode 100644 pkgs/misc/scrcpy/default.nix

diff --git a/pkgs/by-name/sc/scrcpy/package.nix b/pkgs/by-name/sc/scrcpy/package.nix
new file mode 100644
index 000000000000..080c6ea37512
--- /dev/null
+++ b/pkgs/by-name/sc/scrcpy/package.nix
@@ -0,0 +1,79 @@
+{ lib
+, stdenv
+, fetchurl
+, fetchFromGitHub
+, makeWrapper
+, meson
+, ninja
+, pkg-config
+, runtimeShell
+, installShellFiles
+
+, android-tools
+, ffmpeg
+, libusb1
+, SDL2
+}:
+
+let
+  version = "2.6";
+  prebuilt_server = fetchurl {
+    name = "scrcpy-server";
+    inherit version;
+    url = "https://github.com/Genymobile/scrcpy/releases/download/v${version}/scrcpy-server-v${version}";
+    hash = "sha256-e3I/95on8U5uuqqufvlUjEBlHJTmTReGErE633FY6y4=";
+  };
+in
+stdenv.mkDerivation rec {
+  pname = "scrcpy";
+  inherit version;
+
+  src = fetchFromGitHub {
+    owner = "Genymobile";
+    repo = "scrcpy";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-ROtdqWcpMZ+AtKr80QofSlDDaxSFEJQTrlt+8h67uPk=";
+  };
+
+  #   display.c: When run without a hardware accelerator, this allows the command to continue working rather than failing unexpectedly.
+  #   This can happen when running on non-NixOS because then scrcpy seems to have a hard time using the host OpenGL-supporting hardware.
+  #   It would be better to fix the OpenGL problem, but that seems much more intrusive.
+  postPatch = ''
+    substituteInPlace app/src/display.c \
+      --replace "SDL_RENDERER_ACCELERATED" "SDL_RENDERER_ACCELERATED || SDL_RENDERER_SOFTWARE"
+  '';
+
+  nativeBuildInputs = [ makeWrapper meson ninja pkg-config installShellFiles ];
+
+  buildInputs = [ ffmpeg SDL2 libusb1 ];
+
+  # Manually install the server jar to prevent Meson from "fixing" it
+  preConfigure = ''
+    echo -n > server/meson.build
+  '';
+
+  postInstall = ''
+    mkdir -p "$out/share/scrcpy"
+    ln -s "${prebuilt_server}" "$out/share/scrcpy/scrcpy-server"
+
+    # runtime dep on `adb` to push the server
+    wrapProgram "$out/bin/scrcpy" --prefix PATH : "${android-tools}/bin"
+  '' + lib.optionalString stdenv.isLinux ''
+    substituteInPlace $out/share/applications/scrcpy-console.desktop \
+      --replace "/bin/bash" "${runtimeShell}"
+  '';
+
+  meta = {
+    description = "Display and control Android devices over USB or TCP/IP";
+    homepage = "https://github.com/Genymobile/scrcpy";
+    changelog = "https://github.com/Genymobile/scrcpy/releases/tag/v${version}";
+    sourceProvenance = with lib.sourceTypes; [
+      fromSource
+      binaryBytecode # server
+    ];
+    license = lib.licenses.asl20;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ deltaevo ryand56 ];
+    mainProgram = "scrcpy";
+  };
+}
diff --git a/pkgs/misc/scrcpy/default.nix b/pkgs/misc/scrcpy/default.nix
deleted file mode 100644
index 2f41aea56fad..000000000000
--- a/pkgs/misc/scrcpy/default.nix
+++ /dev/null
@@ -1,79 +0,0 @@
-{ lib
-, stdenv
-, fetchurl
-, fetchFromGitHub
-, makeWrapper
-, meson
-, ninja
-, pkg-config
-, runtimeShell
-, installShellFiles
-
-, android-tools
-, ffmpeg
-, libusb1
-, SDL2
-}:
-
-let
-  version = "2.5";
-  prebuilt_server = fetchurl {
-    name = "scrcpy-server";
-    inherit version;
-    url = "https://github.com/Genymobile/scrcpy/releases/download/v${version}/scrcpy-server-v${version}";
-    hash = "sha256-FIixEF1q/1NIc6Jr9hDNKuoG7oZ916TZxrssCROW6xU=";
-  };
-in
-stdenv.mkDerivation rec {
-  pname = "scrcpy";
-  inherit version;
-
-  src = fetchFromGitHub {
-    owner = "Genymobile";
-    repo = "scrcpy";
-    rev = "refs/tags/v${version}";
-    hash = "sha256-VdZZ23tlWYvDgETfce7kYy/kdwDGBEBzB6UfplorAbE=";
-  };
-
-  #   display.c: When run without a hardware accelerator, this allows the command to continue working rather than failing unexpectedly.
-  #   This can happen when running on non-NixOS because then scrcpy seems to have a hard time using the host OpenGL-supporting hardware.
-  #   It would be better to fix the OpenGL problem, but that seems much more intrusive.
-  postPatch = ''
-    substituteInPlace app/src/display.c \
-      --replace "SDL_RENDERER_ACCELERATED" "SDL_RENDERER_ACCELERATED || SDL_RENDERER_SOFTWARE"
-  '';
-
-  nativeBuildInputs = [ makeWrapper meson ninja pkg-config installShellFiles ];
-
-  buildInputs = [ ffmpeg SDL2 libusb1 ];
-
-  # Manually install the server jar to prevent Meson from "fixing" it
-  preConfigure = ''
-    echo -n > server/meson.build
-  '';
-
-  postInstall = ''
-    mkdir -p "$out/share/scrcpy"
-    ln -s "${prebuilt_server}" "$out/share/scrcpy/scrcpy-server"
-
-    # runtime dep on `adb` to push the server
-    wrapProgram "$out/bin/scrcpy" --prefix PATH : "${android-tools}/bin"
-  '' + lib.optionalString stdenv.isLinux ''
-    substituteInPlace $out/share/applications/scrcpy-console.desktop \
-      --replace "/bin/bash" "${runtimeShell}"
-  '';
-
-  meta = {
-    description = "Display and control Android devices over USB or TCP/IP";
-    homepage = "https://github.com/Genymobile/scrcpy";
-    changelog = "https://github.com/Genymobile/scrcpy/releases/tag/v${version}";
-    sourceProvenance = with lib.sourceTypes; [
-      fromSource
-      binaryBytecode # server
-    ];
-    license = lib.licenses.asl20;
-    platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [ deltaevo ryand56 ];
-    mainProgram = "scrcpy";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 512c0534e0f8..25e367c55b02 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12718,8 +12718,6 @@ with pkgs;
     inherit (darwin.apple_sdk.libs) utmp;
   };
 
-  scrcpy = callPackage ../misc/scrcpy { };
-
   screen-message = callPackage ../tools/X11/screen-message { };
 
   screenkey = callPackage ../applications/video/screenkey { };
