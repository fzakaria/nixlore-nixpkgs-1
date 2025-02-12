From: "nikolaizombie1" <fabio.matos999@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] waytrogen: 0.6.8 -> 0.6.9
Date: Wed, 12 Feb 2025 00:09:01 +0000
Message-ID: <381316.patch.2be02aaa18ee@nixpkgs.nixlore.dev>
In-Reply-To: <381316@nixpkgs.nixlore.dev>
References: <381316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381316/commits/2be02aaa18ee4fbb33e29ec34fecc9dcf4b53cd1
X-GitHub-Login: nikolaizombie1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/waytrogen/package.nix | 46 ++++++++++++++++-----------
 1 file changed, 28 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/wa/waytrogen/package.nix b/pkgs/by-name/wa/waytrogen/package.nix
index 95d3746a7820..87bfcfdc749d 100644
--- a/pkgs/by-name/wa/waytrogen/package.nix
+++ b/pkgs/by-name/wa/waytrogen/package.nix
@@ -6,46 +6,56 @@
   wrapGAppsHook4,
   glib,
   nix-update-script,
+  stdenv,
+  meson,
+  ninja,
+  cargo,
+  rustc,
+  sqlite,
+  openssl,
 }:
 
-rustPlatform.buildRustPackage rec {
+stdenv.mkDerivation rec {
   pname = "waytrogen";
-  version = "0.6.8";
+  version = "0.6.9";
 
   src = fetchFromGitHub {
     owner = "nikolaizombie1";
     repo = "waytrogen";
     tag = version;
-    hash = "sha256-/NvLgC1IB3YrilnuuZFMuDYaUDQ4fDrtYNf1xL8H+Ng=";
+    hash = "sha256-bHQhgavD7L0jCWafOGnGRGOBigdcpSBvsFxTlJudZSY=";
   };
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-cdomE3K8T1urvRK1TAm+IvnKC8ZuPgEVnN3TzlJVtBQ=";
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit src;
+    name = "${pname}-${version}";
+    hash = "sha256-577bzSc2iEoTotG55qBZOR3SdRUvp3gGQP2zrtkePAw=";
+  };
 
   nativeBuildInputs = [
     pkg-config
     wrapGAppsHook4
+    meson
+    ninja
+    rustPlatform.cargoSetupHook
+    cargo
+    rustc
+  ];
+
+  buildInputs = [
+    glib
+    sqlite
+    openssl
   ];
 
-  buildInputs = [ glib ];
+  preBuild = ''export OUT_PATH=$out'';
 
   env = {
     OPENSSL_NO_VENDOR = 1;
   };
 
-  postBuild = ''
-    install -Dm644 org.Waytrogen.Waytrogen.gschema.xml -t $out/share/gsettings-schemas/$name/glib-2.0/schemas
-    glib-compile-schemas $out/share/gsettings-schemas/$name/glib-2.0/schemas
-  '';
-
-  postInstall = ''
-    install -Dm644 waytrogen.desktop $out/share/applications/waytrogen.desktop
-    install -Dm644 README-Assets/WaytrogenLogo.svg $out/share/icons/hicolor/scalable/apps/waytrogen.svg
-    while IFS= read -r lang; do
-          mkdir -p $out/share/locale/$lang/LC_MESSAGES
-          msgfmt locales/$lang/LC_MESSAGES/waytrogen.po -o $out/share/locale/$lang/LC_MESSAGES/waytrogen.mo
-    done < locales/LINGUAS
-  '';
+  mesonFlags = [ "-Dcargo_features=nixos" ];
 
   passthru.updateScript = nix-update-script { };
 
