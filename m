From: "Nadia Holmquist Pedersen" <nadia@nhp.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sdl2-compat: init at 2.30.52
Date: Sun, 09 Feb 2025 02:45:05 +0000
Message-ID: <380523.patch.65f3e6c9b368@nixpkgs.nixlore.dev>
In-Reply-To: <380523@nixpkgs.nixlore.dev>
References: <380523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380523/commits/65f3e6c9b368ea1754fdcb925b9bb102e90639a7
X-GitHub-Login: nadiaholmquist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sd/sdl2-compat/package.nix | 98 +++++++++++++++++++++++++
 1 file changed, 98 insertions(+)
 create mode 100644 pkgs/by-name/sd/sdl2-compat/package.nix

diff --git a/pkgs/by-name/sd/sdl2-compat/package.nix b/pkgs/by-name/sd/sdl2-compat/package.nix
new file mode 100644
index 000000000000..d64f5435a65d
--- /dev/null
+++ b/pkgs/by-name/sd/sdl2-compat/package.nix
@@ -0,0 +1,98 @@
+{
+  cmake,
+  lib,
+  fetchFromGitHub,
+  monado,
+  ninja,
+  nix-update-script,
+  SDL2_ttf,
+  SDL2_net,
+  SDL2_gfx,
+  SDL2_sound,
+  SDL2_mixer,
+  SDL2_image,
+  sdl3,
+  stdenv,
+  testers,
+  testSupport ? true,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "sdl2-compat";
+  version = "2.30.52";
+
+  src = fetchFromGitHub {
+    owner = "libsdl-org";
+    repo = "sdl2-compat";
+    tag = "release-${finalAttrs.version}";
+    hash = "sha256-pdY+yrLWIjMTjmKdYvX4DjzXy2cKaw6P90BPu8K163k";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+  ];
+
+  buildInputs = [
+    sdl3
+  ];
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  outputBin = "dev";
+
+  cmakeFlags = [
+    (lib.cmakeBool "SDL2COMPAT_TESTS" finalAttrs.finalPackage.doCheck)
+  ];
+
+  doCheck = testSupport && stdenv.buildPlatform.canExecute stdenv.hostPlatform;
+
+  postFixup =
+    if stdenv.hostPlatform.isDarwin then
+      ''
+        install_name_tool -add_rpath ${lib.makeLibraryPath [ sdl3 ]} $out/lib/libSDL2.dylib
+      ''
+    else
+      ''
+        patchelf --add-rpath ${lib.makeLibraryPath [ sdl3 ]} $out/lib/libSDL2.so
+      '';
+
+  passthru = {
+    tests =
+      let
+        replaceSDL2 = drv: drv.override { SDL2 = finalAttrs.finalPackage; };
+      in
+      {
+        pkg-config = testers.hasPkgConfigModules { package = finalAttrs.finalPackage; };
+        SDL2_ttf = replaceSDL2 SDL2_ttf;
+        SDL2_net = replaceSDL2 SDL2_net;
+        SDL2_gfx = replaceSDL2 SDL2_gfx;
+        SDL2_sound = replaceSDL2 SDL2_sound;
+        SDL2_mixer = replaceSDL2 SDL2_mixer;
+        SDL2_image = replaceSDL2 SDL2_image;
+      }
+      // lib.optionalAttrs stdenv.hostPlatform.isLinux {
+        monado = replaceSDL2 monado;
+      };
+
+    updateScript = nix-update-script {
+      extraArgs = [
+        "--version-regex"
+        "release-(.*)"
+      ];
+    };
+  };
+
+  meta = {
+    description = "SDL2 compatibility layer that uses SDL3 behind the scenes";
+    homepage = "https://libsdl.org";
+    changelog = "https://github.com/libsdl-org/sdl2-compat/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.zlib;
+    maintainers = with lib.maintainers; [ nadiaholmquist ];
+    platforms = lib.platforms.unix;
+    pkgConfigModules = [ "sdl2_compat" ];
+  };
+})
