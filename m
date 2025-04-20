From: "gileri" <e+pgp9225@linuxw.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cortex-command-community-project: init at 6.2.2
Date: Sun, 20 Apr 2025 22:06:15 +0000
Message-ID: <400403.patch.617b982c46a1@nixpkgs.nixlore.dev>
In-Reply-To: <400403@nixpkgs.nixlore.dev>
References: <400403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400403/commits/617b982c46a149754cd3d415458118cbdbfd5259
X-GitHub-Login: gileri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../package.nix                               | 82 +++++++++++++++++++
 1 file changed, 82 insertions(+)
 create mode 100644 pkgs/by-name/co/cortex-command-community-project/package.nix

diff --git a/pkgs/by-name/co/cortex-command-community-project/package.nix b/pkgs/by-name/co/cortex-command-community-project/package.nix
new file mode 100644
index 000000000000..ec2f85a455bf
--- /dev/null
+++ b/pkgs/by-name/co/cortex-command-community-project/package.nix
@@ -0,0 +1,82 @@
+{
+  stdenv,
+  fetchFromGitHub,
+  fetchpatch,
+  flac,
+  lib,
+  libGL,
+  libpng,
+  libpulseaudio,
+  lz4,
+  luajit,
+  meson,
+  minizip,
+  ninja,
+  nix-update-script,
+  pkg-config,
+  SDL2,
+  SDL2_image,
+  tbb,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "cortex-command-community-project";
+  version = "6.2.2";
+
+  src = fetchFromGitHub {
+    owner = "cortex-command-community";
+    repo = "Cortex-Command-Community-Project";
+    tag = "v${version}";
+    hash = "sha256-srbV6Nh+ecyV0dkY835vhzpMSzmnvANym453L72cmGI=";
+  };
+
+  patches = [
+    (fetchpatch {
+      name = "runner.patch";
+      url = "https://github.com/cortex-command-community/Cortex-Command-Community-Project/commit/0aa22156567d48cb12ac39e31aec8aeb0ea7fb83.patch";
+      hash = "sha256-2rpJtKjRebjVOjj3wlNfFBQjbn9UdEcIBWCkyZgzd+8=";
+    })
+  ];
+
+  postFixup = ''
+    patchelf --set-rpath ${lib.makeLibraryPath [ libpulseaudio ]} $out/lib/CortexCommand/libfmod.so*
+  '';
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+  ];
+
+  buildInputs = [
+    SDL2
+    flac
+    libpng
+    libpulseaudio
+    libGL
+    lz4
+    luajit
+    minizip
+    SDL2_image
+    tbb
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Cortex Command Community Project";
+    longDescription = ''
+      The Cortex Command Community Project is Free/Libre and Open Source under GNU AGPL v3.
+      This is a community-driven effort to continue the development of Cortex Command.
+    '';
+    homepage = "https://cortex-command-community.github.io/";
+    changelog = "https://github.com/cortex-command-community/Cortex-Command-Community-Project/blob/v${version}/CHANGELOG.md";
+    license = with lib.licenses; [
+      agpl3Only # Cortex Command Community Project
+      unfreeRedistributable # fmod
+    ];
+    maintainers = with lib.maintainers; [ gileri ];
+    mainProgram = "CortexCommand";
+    platforms = [ "x86_64-linux" ];
+  };
+}
