From: "mksafavi" <mksafavi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hypertimer: init at 0.2.3
Date: Sun, 08 Dec 2024 01:15:56 +0000
Message-ID: <363006.patch.616982e9828a@nixpkgs.nixlore.dev>
In-Reply-To: <363006@nixpkgs.nixlore.dev>
References: <363006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363006/commits/616982e9828a7a435362873ef72853d782c63daf
X-GitHub-Login: mksafavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hypertimer/package.nix | 92 ++++++++++++++++++++++++++
 1 file changed, 92 insertions(+)
 create mode 100644 pkgs/by-name/hy/hypertimer/package.nix

diff --git a/pkgs/by-name/hy/hypertimer/package.nix b/pkgs/by-name/hy/hypertimer/package.nix
new file mode 100644
index 000000000000..a89e35234c36
--- /dev/null
+++ b/pkgs/by-name/hy/hypertimer/package.nix
@@ -0,0 +1,92 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitea,
+  autoPatchelfHook,
+  godot_4,
+  godot_4-export-templates,
+  libGL,
+  alsa-lib,
+  libpulseaudio,
+  libX11,
+  libXcursor,
+  libXext,
+  libXi,
+  libXrandr,
+  vulkan-loader,
+}:
+
+let
+  godot_version_folder = lib.replaceStrings [ "-" ] [ "." ] godot_4.version;
+  version = "0.2.3";
+in
+stdenv.mkDerivation {
+  name = "hypertimer";
+
+  src = fetchFromGitea {
+    domain = "codeberg.org";
+    owner = "unfa";
+    repo = "hypertimer";
+    rev = version;
+    hash = "sha256-OFSl58VLjft5BO2QMo0HRYozMI+SBHB+jbVvKQPPnIY=";
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+    godot_4
+  ];
+
+  runtimeDependencies = map lib.getLib [
+    libGL
+    alsa-lib
+    libpulseaudio
+    libX11
+    libXcursor
+    libXext
+    libXi
+    libXrandr
+    vulkan-loader
+  ];
+
+  buildPhase = ''
+    runHook preBuild
+
+    export HOME=$(mktemp -d)
+    mkdir -p $HOME/.local/share/godot/export_templates
+    ln -s "${godot_4-export-templates}" "$HOME/.local/share/godot/export_templates/${godot_version_folder}"
+    mkdir -p build
+    godot4 --headless --export-release "Linux/X11" ./build/hypertimer
+
+    runHook postBuild
+  '';
+
+  postBuild = ''
+    printf "[Desktop Entry]
+    Name=Hypertimer
+    Exec=$out/bin/hypertimer
+    Icon=hypertimer
+    Terminal=false
+    Type=Application" > hypertimer.desktop
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    install -D -m 755 -t $out/bin ./build/hypertimer
+    install -D -m 644 -t $out/share/applications ./hypertimer.desktop
+    install -D -m 644 -T ./icon.png $out/share/icons/hicolor/128x128/apps/hypertimer.png
+
+    runHook postInstall
+  '';
+
+  meta = {
+    homepage = "https://codeberg.org/unfa/HyperTimer";
+    description = "A visual countdown timer designed to require minimal effort to read and provide a reliable time reference";
+    license = lib.licenses.gpl3Plus;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ mksafavi ];
+    mainProgram = "hypertimer";
+  };
+}
