From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] 4d-minesweeper: fix package name
Date: Thu, 25 Apr 2024 11:53:32 +0000
Message-ID: <306763.patch.24776b235eec@nixpkgs.nixlore.dev>
In-Reply-To: <306763@nixpkgs.nixlore.dev>
References: <306763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306763/commits/24776b235eecd7fcbcd0c698359b53995c88c9d6
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 pkgs/by-name/4d/4d-minesweeper/package.nix  | 89 ---------------------
 pkgs/by-name/_4/_4d-minesweeper/package.nix | 89 +++++++++++++++++++++
 2 files changed, 89 insertions(+), 89 deletions(-)
 delete mode 100644 pkgs/by-name/4d/4d-minesweeper/package.nix
 create mode 100644 pkgs/by-name/_4/_4d-minesweeper/package.nix

diff --git a/pkgs/by-name/4d/4d-minesweeper/package.nix b/pkgs/by-name/4d/4d-minesweeper/package.nix
deleted file mode 100644
index 006480efc058..000000000000
--- a/pkgs/by-name/4d/4d-minesweeper/package.nix
+++ /dev/null
@@ -1,89 +0,0 @@
-{ lib
-, fetchFromGitHub
-, stdenv
-, unzip
-, alsa-lib
-, gcc-unwrapped
-, git
-, godot3-export-templates
-, godot3-headless
-, libGLU
-, libX11
-, libXcursor
-, libXext
-, libXfixes
-, libXi
-, libXinerama
-, libXrandr
-, libXrender
-, libglvnd
-, libpulseaudio
-, zlib
-}:
-
-stdenv.mkDerivation {
-  pname = "4d-minesweeper";
-  version = "2.0";
-
-  src = fetchFromGitHub {
-    owner = "gapophustu";
-    repo = "4D-Minesweeper";
-    rev = "db176d8aa5981a597bbae6a1a74aeebf0f376df4";
-    sha256 = "sha256-A5QKqCo9TTdzmK13WRSAfkrkeUqHc4yQCzy4ZZ9uX2M=";
-  };
-
-  nativeBuildInputs = [
-    godot3-headless
-    unzip
-  ];
-
-  buildInputs = [
-    alsa-lib
-    gcc-unwrapped.lib
-    git
-    libGLU
-    libX11
-    libXcursor
-    libXext
-    libXfixes
-    libXi
-    libXinerama
-    libXrandr
-    libXrender
-    libglvnd
-    libpulseaudio
-    zlib
-  ];
-
-  buildPhase = ''
-    runHook preBuild
-
-    # Cannot create file '/homeless-shelter/.config/godot/projects/...'
-    export HOME=$TMPDIR
-
-    # Link the export-templates to the expected location. The --export commands
-    # expects the template-file at .../templates/3.2.3.stable/linux_x11_64_release
-    # with 3.2.3 being the version of godot.
-    mkdir -p $HOME/.local/share/godot
-    ln -s ${godot3-export-templates}/share/godot/templates $HOME/.local/share/godot
-
-    mkdir -p $out/bin/
-    cd source/
-    godot3-headless --export "Linux/X11" $out/bin/4d-minesweeper
-
-    runHook postBuild
-  '';
-
-  dontInstall = true;
-  dontFixup = true;
-  dontStrip = true;
-
-  meta = with lib; {
-    homepage = "https://github.com/gapophustu/4D-Minesweeper";
-    description = "A 4D Minesweeper game written in Godot";
-    license = licenses.mpl20;
-    platforms   = platforms.linux;
-    maintainers = with maintainers; [ nayala ];
-    mainProgram = "4d-minesweeper";
-  };
-}
diff --git a/pkgs/by-name/_4/_4d-minesweeper/package.nix b/pkgs/by-name/_4/_4d-minesweeper/package.nix
new file mode 100644
index 000000000000..006480efc058
--- /dev/null
+++ b/pkgs/by-name/_4/_4d-minesweeper/package.nix
@@ -0,0 +1,89 @@
+{ lib
+, fetchFromGitHub
+, stdenv
+, unzip
+, alsa-lib
+, gcc-unwrapped
+, git
+, godot3-export-templates
+, godot3-headless
+, libGLU
+, libX11
+, libXcursor
+, libXext
+, libXfixes
+, libXi
+, libXinerama
+, libXrandr
+, libXrender
+, libglvnd
+, libpulseaudio
+, zlib
+}:
+
+stdenv.mkDerivation {
+  pname = "4d-minesweeper";
+  version = "2.0";
+
+  src = fetchFromGitHub {
+    owner = "gapophustu";
+    repo = "4D-Minesweeper";
+    rev = "db176d8aa5981a597bbae6a1a74aeebf0f376df4";
+    sha256 = "sha256-A5QKqCo9TTdzmK13WRSAfkrkeUqHc4yQCzy4ZZ9uX2M=";
+  };
+
+  nativeBuildInputs = [
+    godot3-headless
+    unzip
+  ];
+
+  buildInputs = [
+    alsa-lib
+    gcc-unwrapped.lib
+    git
+    libGLU
+    libX11
+    libXcursor
+    libXext
+    libXfixes
+    libXi
+    libXinerama
+    libXrandr
+    libXrender
+    libglvnd
+    libpulseaudio
+    zlib
+  ];
+
+  buildPhase = ''
+    runHook preBuild
+
+    # Cannot create file '/homeless-shelter/.config/godot/projects/...'
+    export HOME=$TMPDIR
+
+    # Link the export-templates to the expected location. The --export commands
+    # expects the template-file at .../templates/3.2.3.stable/linux_x11_64_release
+    # with 3.2.3 being the version of godot.
+    mkdir -p $HOME/.local/share/godot
+    ln -s ${godot3-export-templates}/share/godot/templates $HOME/.local/share/godot
+
+    mkdir -p $out/bin/
+    cd source/
+    godot3-headless --export "Linux/X11" $out/bin/4d-minesweeper
+
+    runHook postBuild
+  '';
+
+  dontInstall = true;
+  dontFixup = true;
+  dontStrip = true;
+
+  meta = with lib; {
+    homepage = "https://github.com/gapophustu/4D-Minesweeper";
+    description = "A 4D Minesweeper game written in Godot";
+    license = licenses.mpl20;
+    platforms   = platforms.linux;
+    maintainers = with maintainers; [ nayala ];
+    mainProgram = "4d-minesweeper";
+  };
+}
