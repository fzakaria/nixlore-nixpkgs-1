From: "Mikael Voss" <mvs@nyantec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oscmix: init at 0-unstable-2025-06-01
Date: Sun, 09 Feb 2025 17:15:50 +0000
Message-ID: <380677.patch.5d4e796fb832@nixpkgs.nixlore.dev>
In-Reply-To: <380677@nixpkgs.nixlore.dev>
References: <380677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380677/commits/5d4e796fb832d9c6e82e478ffc980417f7165968
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/os/oscmix/package.nix | 115 +++++++++++++++++++++++++++++
 1 file changed, 115 insertions(+)
 create mode 100644 pkgs/by-name/os/oscmix/package.nix

diff --git a/pkgs/by-name/os/oscmix/package.nix b/pkgs/by-name/os/oscmix/package.nix
new file mode 100644
index 000000000000..eb7ca0a82019
--- /dev/null
+++ b/pkgs/by-name/os/oscmix/package.nix
@@ -0,0 +1,115 @@
+{
+  lib,
+  stdenv,
+
+  fetchFromGitHub,
+
+  pkgsCross,
+  pkg-config,
+  glib,
+  wrapGAppsHook3,
+
+  alsa-lib,
+  gtk3,
+  librsvg,
+  hicolor-icon-theme,
+
+  oscmix,
+  unstableGitUpdater,
+
+  alsaSupport ? stdenv.hostPlatform.isLinux,
+  gtkSupport ? false,
+  enableWebui ? false,
+}:
+
+stdenv.mkDerivation {
+  pname = "oscmix";
+  version = "0-unstable-2025-06-01";
+
+  outputs = [
+    "out"
+    "man"
+  ];
+
+  src = fetchFromGitHub {
+    owner = "michaelforney";
+    repo = "oscmix";
+    rev = "2411b12d8a13b82829caf3b0b628078980c3d3a4";
+    hash = "sha256-b/FzAyTnQJ2t9TdcfEuOhsMixSa1TeYjKXCtyfkG7zs=";
+  };
+
+  nativeBuildInputs =
+    lib.optionals (alsaSupport || gtkSupport) [ pkg-config ]
+    ++ lib.optionals (gtkSupport) [
+      glib
+      wrapGAppsHook3
+    ]
+    ++ lib.optionals (enableWebui) [ pkgsCross.wasi32.stdenv.cc.bintools ];
+
+  buildInputs =
+    lib.optionals alsaSupport [ alsa-lib ]
+    ++ lib.optionals gtkSupport [
+      gtk3
+      librsvg
+      hicolor-icon-theme
+    ];
+
+  makeFlags =
+    let
+      option = bool: if bool then "y" else "n";
+    in
+    [
+      "ALSA=${option alsaSupport}"
+      "GTK=${option gtkSupport}"
+      "WEB=${option enableWebui}"
+    ]
+    ++ lib.optionals (enableWebui) [
+      "WASM_CC=${lib.getExe pkgsCross.wasi32.stdenv.cc}"
+    ];
+
+  installFlags = [
+    "PREFIX=$(out)"
+    "MANDIR=$(man)/share/man"
+  ];
+
+  postInstall = lib.optionalString gtkSupport ''
+    pushd gtk
+
+    schemadir="${glib.makeSchemaPath "$out" "$name"}"
+
+    mkdir -p "$schemadir"
+    cp gschemas.compiled "$schemadir"
+    cp *.{ui,css,svg} "$schemadir"
+
+    cp oscmix-gtk "$out/bin/"
+
+    popd
+  '';
+
+  dontWrapGApps = true;
+
+  fixupPhase = lib.optionalString gtkSupport ''
+    runHook preFixup
+
+    wrapGApp "$out/bin/oscmix-gtk"
+
+    runHook postFixup
+  '';
+
+  passthru = {
+    tests = {
+      oscmix-gtk = oscmix.override { gtkSupport = true; };
+      oscmix-web = oscmix.override { enableWebui = true; };
+    };
+
+    updateScript = unstableGitUpdater { };
+  };
+
+  meta = {
+    description = "Open Sound Control API for RME Fireface UCX II";
+    homepage = "https://github.com/michaelforney/oscmix";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ mvs ];
+    platforms = if alsaSupport then lib.platforms.linux else lib.platforms.all;
+  };
+}
