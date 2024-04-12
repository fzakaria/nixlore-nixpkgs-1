From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doom64ex-minus: init at 1
Date: Fri, 12 Apr 2024 19:43:48 +0000
Message-ID: <303690.patch.2e63e5e51d23@nixpkgs.nixlore.dev>
In-Reply-To: <303690@nixpkgs.nixlore.dev>
References: <303690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303690/commits/2e63e5e51d23e06554b9f7135122c4f877e15437
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/doom64ex-minus/package.nix | 67 ++++++++++++++++++++++
 1 file changed, 67 insertions(+)
 create mode 100644 pkgs/by-name/do/doom64ex-minus/package.nix

diff --git a/pkgs/by-name/do/doom64ex-minus/package.nix b/pkgs/by-name/do/doom64ex-minus/package.nix
new file mode 100644
index 000000000000..5a1b649850b6
--- /dev/null
+++ b/pkgs/by-name/do/doom64ex-minus/package.nix
@@ -0,0 +1,67 @@
+{
+  lib,
+  stdenv,
+  fetchFromSourcehut,
+  sdl3,
+  fluidsynth,
+  libGL,
+  libpng,
+  pkg-config,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "doom64ex-minus";
+  version = "1";
+
+  src = fetchFromSourcehut {
+    owner = "~marcin-serwin";
+    repo = "Doom64EX-Minus";
+    rev = "z${finalAttrs.version}";
+    hash = "sha256-V0+p+UGSMxJSVX22VL9e8MNHlXDRrhdoEND+Dfv04HI=";
+  };
+
+  strictDeps = true;
+  enableParallelBuilding = true;
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    fluidsynth
+    libGL
+    libpng
+    sdl3
+  ];
+
+  makeFlags = [ "PREFIX=${placeholder "out"}" ];
+  env = lib.optionalAttrs stdenv.hostPlatform.isDarwin { LDFLAGS = "-framework OpenGL"; };
+  preBuild = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    buildFlagsArray+=('LIBS=sdl3 fluidsynth libpng')
+  '';
+
+  meta = {
+    description = "Improved, modern version of Doom64EX";
+    homepage = "https://git.sr.ht/~marcin-serwin/Doom64EX-Minus";
+    license = with lib.licenses; [
+      gpl2Plus
+      unfree
+    ];
+    longDescription = ''
+      You will need DOOM64.WAD from Nightdive Studios'
+      DOOM 64 Remastered release. To extract it from the GOG
+      installer, run:
+      ``` bash
+      nix-shell -p innoextract.out --run \
+      'innoextract -g /path/to/installer.exe \
+      -I DOOM64.WAD -d ~/.local/share/doom64ex-minus'
+      ```
+    '';
+    maintainers = with lib.maintainers; [
+      keenanweaver
+      marcin-serwin
+    ];
+    mainProgram = "doom64ex-minus";
+    platforms = lib.platforms.unix;
+  };
+})
