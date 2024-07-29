From: "Marin Kitagawa" <49131888+Marin-Kitagawa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Waveterm: init v0.7.6
Date: Mon, 29 Jul 2024 18:27:19 +0000
Message-ID: <330910.patch.9755e0096ced@nixpkgs.nixlore.dev>
In-Reply-To: <330910@nixpkgs.nixlore.dev>
References: <330910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330910/commits/9755e0096ced157d544c8c10cb077098a7248f0f
X-GitHub-Login: Marin-Kitagawa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../terminal-emulators/waveterm/default.nix   | 98 +++++++++++++++++++
 1 file changed, 98 insertions(+)
 create mode 100644 pkgs/applications/terminal-emulators/waveterm/default.nix

diff --git a/pkgs/applications/terminal-emulators/waveterm/default.nix b/pkgs/applications/terminal-emulators/waveterm/default.nix
new file mode 100644
index 000000000000..429a0e5783b0
--- /dev/null
+++ b/pkgs/applications/terminal-emulators/waveterm/default.nix
@@ -0,0 +1,98 @@
+{
+  lib,
+  stdenv,
+  appimageTools,
+  fetchurl,
+  _7zz,
+}:
+
+let
+  inherit (stdenv.hostPlatform) system;
+  throwSystem = throw "Unsupported system: ${system}";
+
+  pname = "waveterm";
+  version = "0.7.6";
+
+  suffix =
+    {
+      x86_64-linux = "linux-x86_64-${version}.AppImage";
+      x86_64-darwin = "darwin-universal-${version}.dmg";
+      aarch64-darwin = "darwin-universal-${version}.dmg";
+    }
+    .${system} or throwSystem;
+
+  src = fetchurl {
+    url = "https://github.com/wavetermdev/waveterm/releases/download/v${version}/Wave-${suffix}";
+    hash =
+      {
+        x86_64-linux = "sha256-JacFG2jBhLvl+hMkHQG+VfKoDJd1cgU2S3gkloSeh5A=";
+        x86_64-darwin = "sha256-b75eQnUteQ767+crVe+gWfBf7PrrEjoNFVTx8s/jTXM=";
+        aarch64-darwin = "sha256-b75eQnUteQ767+crVe+gWfBf7PrrEjoNFVTx8s/jTXM=";
+      }
+      .${system} or throwSystem;
+  };
+
+  appimageContents = appimageTools.extractType2 { inherit pname version src; };
+
+  meta = with lib; {
+    description = "An Open-Source, AI-Native, Terminal Built for Seamless Workflows";
+    longDescription = ''
+      Wave is an open-source AI-native terminal built for seamless workflows.
+      Wave isn't just another terminal emulator; it's a rethink on how terminals are built.
+      Wave combines command line with the power of the open web to help veteran CLI users and new developers alike.
+    '';
+    homepage = "https://waveterm.dev";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ Marin-Kitagawa ];
+    platforms = [
+      "x86_64-linux"
+      "x86_64-darwin"
+      "aarch64-darwin"
+    ];
+    mainProgram = "waveterm";
+  };
+
+  linux = appimageTools.wrapType2 rec {
+    inherit
+      pname
+      version
+      src
+      meta
+      ;
+
+    profile = ''
+      export LC_ALL=C.UTF-8
+    '';
+
+    extraInstallCommands = ''
+      install -Dm444 ${appimageContents}/Wave.desktop -t $out/share/applications
+      install -Dm444 ${appimageContents}/Wave.png -t $out/share/pixmaps
+      substituteInPlace $out/share/applications/Wave.desktop \
+        --replace 'Exec=AppRun --no-sandbox %U' 'Exec=${pname}'
+    '';
+  };
+
+  darwin = stdenv.mkDerivation {
+    inherit
+      pname
+      version
+      src
+      meta
+      ;
+
+    nativeBuildInputs = [ _7zz ];
+
+    sourceRoot = "Waveterm.app";
+
+    # 7zz did not unpack in setup hook for some reason, done manually here
+    unpackPhase = ''
+      7zz x $src
+    '';
+
+    installPhase = ''
+      mkdir -p $out/Applications/Waveterm.app
+      cp -R . $out/Applications/Waveterm.app
+    '';
+  };
+in
+if stdenv.isDarwin then darwin else linux
