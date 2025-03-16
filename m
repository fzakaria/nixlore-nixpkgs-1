From: "charain" <charain_li@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sdl3-ttf: init at 3.2.0
Date: Sun, 16 Mar 2025 06:56:58 +0000
Message-ID: <390310.patch.27dfabde2abc@nixpkgs.nixlore.dev>
In-Reply-To: <390310@nixpkgs.nixlore.dev>
References: <390310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390310/commits/27dfabde2abcc5e41cfc192718a8697646f824cc
X-GitHub-Login: chai-yuan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Qiming Chu <cchuqiming@gmail.com>
Co-authored-by: Anillc <i@anillc.cn>
---
 pkgs/by-name/sd/sdl3-ttf/package.nix | 76 ++++++++++++++++++++++++++++
 1 file changed, 76 insertions(+)
 create mode 100644 pkgs/by-name/sd/sdl3-ttf/package.nix

diff --git a/pkgs/by-name/sd/sdl3-ttf/package.nix b/pkgs/by-name/sd/sdl3-ttf/package.nix
new file mode 100644
index 000000000000..917ac3c13753
--- /dev/null
+++ b/pkgs/by-name/sd/sdl3-ttf/package.nix
@@ -0,0 +1,76 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fetchpatch,
+  nix-update-script,
+  testers,
+  validatePkgConfig,
+  sdl3,
+  cmake,
+  freetype,
+  harfbuzz,
+  glib,
+  ninja,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "sdl3-ttf";
+  version = "3.2.0";
+
+  src = fetchFromGitHub {
+    owner = "libsdl-org";
+    repo = "SDL_ttf";
+    tag = "release-${finalAttrs.version}";
+    hash = "sha256-eq7yWw7PWIeXWjuNHaQUiV+x0qng4FJNscsYRALK40I=";
+  };
+
+  # fix CMake path handling (remove on next update)
+  patches = [
+    (fetchpatch {
+      url = "https://github.com/libsdl-org/SDL_ttf/commit/ad2ffa825d4535ddfb57861a7e33dff4a9bc6a94.patch?full_index=1";
+      hash = "sha256-emf7UnfB6Rl1+R74lsoIvm9ezDZtjHUS/t4k/RxbaYg=";
+    })
+  ];
+
+  strictDeps = true;
+  doCheck = true;
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+    validatePkgConfig
+  ];
+
+  buildInputs = [
+    sdl3
+    freetype
+    harfbuzz
+    glib
+  ];
+
+  cmakeFlags = [
+    (lib.cmakeBool "SDLTTF_STRICT" true)
+    (lib.cmakeBool "SDLTTF_HARFBUZZ" true)
+    # disable plutosvg (not in nixpkgs)
+    (lib.cmakeBool "SDLTTF_PLUTOSVG" false)
+  ];
+
+  passthru = {
+    updateScript = nix-update-script { };
+    tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+  };
+
+  meta = {
+    description = "SDL TrueType font library";
+    homepage = "https://github.com/libsdl-org/SDL_ttf";
+    changelog = "https://github.com/libsdl-org/SDL_ttf/releases/tag/${toString finalAttrs.src.tag}";
+    license = lib.licenses.zlib;
+    maintainers = with lib.maintainers; [
+      charain
+      Emin017
+    ];
+    pkgConfigModules = [ "sdl3-ttf" ];
+    platforms = lib.platforms.all;
+  };
+})
