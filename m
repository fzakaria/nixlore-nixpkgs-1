From: "Bohdan Tkachenko" <bohdan@tkachenko.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] riff-client: init at 26.10
Date: Thu, 29 Oct 2026 03:03:37 +0000
Message-ID: <580358.patch.2aa13e950b30@nixpkgs.nixlore.dev>
In-Reply-To: <580358@nixpkgs.nixlore.dev>
References: <580358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580358/commits/2aa13e950b304f557315f5ad239d9c0b3604f260
X-GitHub-Login: BohdanTkachenko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Riff (https://github.com/Riff-Developers/riff) is a GTK4/libadwaita Spotify client,
forked from Spot, whose author now recommends it:
https://github.com/xou816/spot#readme

The attribute is riff-client because riff is already taken by an
unrelated DeterminateSystems tool. The executable is still riff.

Assisted-By: Claude Code (Opus 5.5)
---
 pkgs/by-name/ri/riff-client/package.nix | 108 ++++++++++++++++++++++++
 1 file changed, 108 insertions(+)
 create mode 100644 pkgs/by-name/ri/riff-client/package.nix

diff --git a/pkgs/by-name/ri/riff-client/package.nix b/pkgs/by-name/ri/riff-client/package.nix
new file mode 100644
index 000000000000..1b63e748e76d
--- /dev/null
+++ b/pkgs/by-name/ri/riff-client/package.nix
@@ -0,0 +1,108 @@
+{
+  lib,
+  stdenv,
+  alsa-lib,
+  blueprint-compiler,
+  cargo,
+  desktop-file-utils,
+  fetchFromGitHub,
+  fetchurl,
+  gettext,
+  glib,
+  gtk4,
+  jre_headless,
+  libadwaita,
+  libpulseaudio,
+  meson,
+  ninja,
+  openssl,
+  pkg-config,
+  rustPlatform,
+  rustc,
+  wrapGAppsHook4,
+}:
+
+let
+  # Upstream generates its Spotify API crate at build time and pins this
+  # generator version. Newer generators emit a crate whose dependencies
+  # (e.g. reqwest 0.13) don't match upstream's Cargo.lock.
+  openapi-generator-jar = fetchurl {
+    url = "mirror://maven/org/openapitools/openapi-generator-cli/7.12.0/openapi-generator-cli-7.12.0.jar";
+    hash = "sha256-M+ffp6HwTVhAXuEq4Z4sb8KpFJfPLlb6aPGHWpXL8iA=";
+  };
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "riff-client";
+  version = "26.10";
+
+  src = fetchFromGitHub {
+    owner = "Riff-Developers";
+    repo = "riff";
+    # Release tags are sequential numbers; the version comes from meson.build.
+    tag = "v14";
+    hash = "sha256-KxFnQ6wnnnOQlu1IwAI7NGRvFJGqepFCE1D6BzpjjHQ=";
+  };
+
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit (finalAttrs) pname version src;
+    hash = "sha256-C+AFi8d0AlLB4kbUJz/7/fEDP1pVTRxBWsbHhRH/lP8=";
+  };
+
+  postPatch = ''
+    patchShebangs scripts/api/generate-spotify-api.sh
+
+    substituteInPlace src/meson.build --replace-fail \
+      "cargo_output = 'src' / rust_target / meson.project_name()" \
+      "cargo_output = 'src' / '${stdenv.hostPlatform.rust.cargoShortTarget}' / rust_target / meson.project_name()"
+  '';
+
+  nativeBuildInputs = [
+    blueprint-compiler
+    cargo
+    desktop-file-utils
+    gettext
+    glib # for glib-compile-schemas
+    gtk4 # for gtk-update-icon-cache
+    jre_headless # for generating the Spotify API crate
+    meson
+    ninja
+    pkg-config
+    rustPlatform.cargoSetupHook
+    rustc
+    wrapGAppsHook4
+  ];
+
+  buildInputs = [
+    alsa-lib
+    glib
+    gtk4
+    libadwaita
+    libpulseaudio
+    openssl
+  ];
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  mesonBuildType = "release";
+
+  env = {
+    # For https://github.com/Riff-Developers/riff/blob/v14/src/meson.build#L127
+    CARGO_BUILD_TARGET = stdenv.hostPlatform.rust.rustcTargetSpec;
+    OPENAPI_GENERATOR_JAR = openapi-generator-jar;
+  };
+
+  meta = {
+    description = "Native Spotify client for the GNOME desktop, forked from Spot";
+    longDescription = ''
+      Riff is a GTK4/libadwaita Spotify client and the maintained fork of
+      Spot. It requires a Spotify Premium account.
+    '';
+    homepage = "https://github.com/Riff-Developers/riff";
+    changelog = "https://github.com/Riff-Developers/riff/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ BohdanTkachenko ];
+    mainProgram = "riff";
+    platforms = lib.platforms.linux;
+  };
+})
