From: "ckie" <git-525ff67@ckie.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] minimeters: init at 0.8.8
Date: Sun, 22 Oct 2023 16:59:17 +0000
Message-ID: <262773.patch.8a5ec60d1b0f@nixpkgs.nixlore.dev>
In-Reply-To: <262773@nixpkgs.nixlore.dev>
References: <262773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262773/commits/8a5ec60d1b0f1f9743e4d6e9db227e58b40283ed
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Newer versions (v0.8.14 as of writing) *are* available, but they are broken in Linux+X11,
developer response in the MiniMeters discord (unfortunately)
https://discord.com/channels/795450567178453032/1165672857330790472/1165686621769830400

Developer says they'll look into it.
---
 pkgs/by-name/mi/minimeters/package.nix | 62 ++++++++++++++++++++++++++
 1 file changed, 62 insertions(+)
 create mode 100644 pkgs/by-name/mi/minimeters/package.nix

diff --git a/pkgs/by-name/mi/minimeters/package.nix b/pkgs/by-name/mi/minimeters/package.nix
new file mode 100644
index 000000000000..e48723cf464c
--- /dev/null
+++ b/pkgs/by-name/mi/minimeters/package.nix
@@ -0,0 +1,62 @@
+{ lib
+, stdenv
+, appimageTools
+, requireFile
+, unzip
+, autoPatchelfHook
+, openssl
+, SDL2
+, pulseaudio
+, freetype
+}:
+
+stdenv.mkDerivation {
+  pname = "minimeters";
+  version = "0.8.8";
+
+  src = requireFile {
+    name = "MiniMeters-Linux-v0.8.8.zip";
+    hash = "sha256-6Gi3Y1WWOyU5o/qwPTEV0MkbDnGm/n9P4GWQKM8v/iU=";
+    url = ''https://directmusic.itch.io/minimeters (Legacy versions, extract "MiniMeters 0.8.8.zip")'';
+  };
+
+  dontConfigure = true;
+  dontBuild = true;
+  dontStrip = true;
+  sourceRoot = "."; # stdenv tries to go into the vst3 subfolder
+
+  nativeBuildInputs = [ appimageTools.appimage-exec autoPatchelfHook unzip ];
+  buildInputs = [ openssl SDL2 stdenv.cc.cc stdenv.cc.libc freetype ];
+
+  # Technically ALSA is also supported but it runs *horribly*, so we force pulse:
+  # The upstream distribution also ships PortAudio for some reason, but it doesn't
+  # appear to be used on Linux.
+  runtimeDependencies = [ pulseaudio ];
+
+  postUnpack = ''
+    # we cannot use appimageTools.extract because the propietary binary is a zip
+    appimage-exec.sh -x extracted MiniMeters.AppImage
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/{share,bin,lib/{clap,vst3}}
+    cp -r extracted/usr/share/{icons,applications} $out/share
+    cp extracted/usr/bin/MiniMeters $out/bin
+    cp MiniMetersServer.clap $out/lib/clap || >&2 echo "clap plugin missing"
+    cp -r MiniMetersServer.vst3 $out/lib/vst3
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "A simple standalone audio metering app";
+    homepage = "https://minimeters.app";
+    changelog = "https://minimeters.app/changelog";
+    license = licenses.unfree;
+    maintainers = with maintainers; [ ckie ];
+    # some darwin/windows builds are also available, but not packaged
+    platforms = [ "x86_64-linux" ];
+  };
+}
