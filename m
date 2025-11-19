From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazaar: init at 0.5.10
Date: Wed, 19 Nov 2025 19:42:18 +0000
Message-ID: <415884.r3484443750@nixpkgs.nixlore.dev>
In-Reply-To: <415884@nixpkgs.nixlore.dev>
References: <415884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415884#pullrequestreview-3484443750
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

@dtomvan 

Now that GNOME 49's platform development packages are in master, this PR can be reopened, please also add me as a co-maintainer. 

```diff
diff --git a/pkgs/by-name/ba/bazaar/package.nix b/pkgs/by-name/ba/bazaar/package.nix
index 5a305b6c6e76..aa713e5064a3 100644
--- a/pkgs/by-name/ba/bazaar/package.nix
+++ b/pkgs/by-name/ba/bazaar/package.nix
@@ -1,17 +1,16 @@
 {
   lib,
   stdenv,
-  rustPlatform,
   fetchFromGitHub,
-  fetchFromGitLab,
-  replaceVars,
+  blueprint-compiler,
+  desktop-file-utils,
+  meson,
+  ninja,
+  pkg-config,
   wrapGAppsHook4,
-  nix-update-script,
-
   appstream,
   bubblewrap,
   flatpak,
-  gobject-introspection,
   glycin-loaders,
   gtk4,
   json-glib,
@@ -21,101 +20,19 @@
   libsoup_3,
   libxmlb,
   libyaml,
-
-  blueprint-compiler,
-  desktop-file-utils,
-  meson,
-  ninja,
-  pkg-config,
-  python3,
+  md4c,
+  nix-update-script,
 }:
 
-let
-  version = "2.0.2";
-  src = fetchFromGitLab {
-    domain = "gitlab.gnome.org";
-    owner = "GNOME";
-    repo = "glycin";
-    tag = version;
-    hash = "sha256-HLvdDQ1rXm2JTUwot07qOIzNaK/sK6zLswips8oIp9c=";
-  };
-
-  bwrap = lib.getExe' bubblewrap "bwrap";
-
-  glycinPathsPatch = replaceVars ./libglycin-bind-correct-paths.patch {
-    inherit bwrap;
-  };
-
-  cargoDeps = rustPlatform.fetchCargoVendor {
-    inherit version src;
-    pname = "libglycin";
-    hash = "sha256-IaiQ1OdmlBcIYyruG6p/rrOxq7x8csF/W3ONerh2lAA=";
-  };
-
-  glycin = libglycin.overrideAttrs (
-    _final: prev: {
-      inherit src version cargoDeps;
-      nativeBuildInputs = prev.nativeBuildInputs ++ [
-        python3
-      ];
-      mesonFlags = prev.mesonFlags ++ [
-        "-Dglycin-thumbnailer=false"
-      ];
-
-      patches = (if prev ? patches then prev.patches else [ ]) ++ [
-        glycinPathsPatch
-        # Otherwise the PATH will be cleared and bwrap could not be found
-        ./libglycin-inherit-path.patch
-        # weird known issue with unexpected versions of bubblewrap
-        # https://gitlab.gnome.org/GNOME/glycin/-/issues/88
-        (replaceVars ./libglycin-no-seccomp.patch {
-          inherit bwrap;
-        })
-      ];
-
-      postPatch = ''
-        patchShebangs build-aux
-      '';
-    }
-  );
-
-  loaders = glycin-loaders.overrideAttrs (
-    _final: prev: {
-      inherit version src cargoDeps;
-      cargoVendorDir = null;
-      nativeBuildInputs = prev.nativeBuildInputs ++ [
-        python3
-      ];
-      buildInputs = prev.buildInputs ++ [
-        glycin
-        gobject-introspection
-      ];
-      patches = [
-        glycinPathsPatch
-      ];
-      mesonFlags = prev.mesonFlags ++ [
-        "-Dlibglycin-gtk4=false"
-      ];
-      postPatch = ''
-        patchShebangs build-aux
-        substituteInPlace glycin-loaders/meson.build \
-          --replace-fail "cargo_target_dir / rust_target / loader," "cargo_target_dir / '${stdenv.hostPlatform.rust.cargoShortTarget}' / rust_target / loader,"
-        substituteInPlace glycin-thumbnailer/meson.build \
-          --replace-fail "cargo_target_dir / rust_target / 'glycin-thumbnailer'," "cargo_target_dir / '${stdenv.hostPlatform.rust.cargoShortTarget}' / rust_target / 'glycin-thumbnailer',"
-      '';
-    }
-  );
-in
-
 stdenv.mkDerivation (finalAttrs: {
   pname = "bazaar";
-  version = "0.5.5";
+  version = "0.5.10";
 
   src = fetchFromGitHub {
     owner = "kolunmi";
     repo = "bazaar";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-KNQNF/uR9rGN+4/l1otqK+etA+jFtrdJ18Ecg1eaKNE=";
+    hash = "sha256-isswXfOJZ04MQbaQ6AcNSxasNllGSRS6vukskS0FvCk=";
   };
 
   nativeBuildInputs = [
@@ -134,21 +51,22 @@ stdenv.mkDerivation (finalAttrs: {
     json-glib
     libadwaita
     libdex
-    glycin
+    libglycin
     libsoup_3
     libxmlb
     libyaml
+    md4c
   ];
 
   preFixup = ''
     gappsWrapperArgs+=(
       --prefix PATH : "$out/bin:${lib.makeBinPath [ bubblewrap ]}"
-      --prefix XDG_DATA_DIRS : "${loaders}/share"
+      --prefix XDG_DATA_DIRS : "${glycin-loaders}/share"
     )
   '';
 
   passthru = {
-    inherit glycinPathsPatch;
+    inherit (libglycin) glycinPathsPatch;
     updateScript = nix-update-script { };
   };
 
@@ -156,7 +74,10 @@ stdenv.mkDerivation (finalAttrs: {
     description = "FlatHub-first app store for GNOME";
     homepage = "https://github.com/kolunmi/bazaar";
     license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [ dtomvan ];
+    maintainers = with lib.maintainers; [
+      dtomvan
+      normalcea
+    ];
     mainProgram = "bazaar";
     platforms = lib.platforms.linux;
   };
```
