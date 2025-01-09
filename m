From: "Mutsuha Asada" <me@momee.mt>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] satysfi: moved to by-name
Date: Thu, 09 Jan 2025 08:44:18 +0000
Message-ID: <372315.patch.758c8b613efb@nixpkgs.nixlore.dev>
In-Reply-To: <372315@nixpkgs.nixlore.dev>
References: <372315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372315/commits/758c8b613efbc0d64284797b3d5c9c9f2c318802
X-GitHub-Login: momeemt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sa/satysfi/package.nix        | 95 ++++++++++++++++++++++
 pkgs/tools/typesetting/satysfi/default.nix | 94 ---------------------
 pkgs/top-level/all-packages.nix            |  4 -
 3 files changed, 95 insertions(+), 98 deletions(-)
 create mode 100644 pkgs/by-name/sa/satysfi/package.nix
 delete mode 100644 pkgs/tools/typesetting/satysfi/default.nix

diff --git a/pkgs/by-name/sa/satysfi/package.nix b/pkgs/by-name/sa/satysfi/package.nix
new file mode 100644
index 000000000000..324008b75e80
--- /dev/null
+++ b/pkgs/by-name/sa/satysfi/package.nix
@@ -0,0 +1,95 @@
+{
+  lib,
+  fetchFromGitHub,
+  ocaml-ng,
+  ipaexfont,
+  junicode,
+  lmodern,
+  lmmath,
+}:
+let
+  camlpdf = ocamlPackages.camlpdf.overrideAttrs {
+    src = fetchFromGitHub {
+      owner = "gfngfn";
+      repo = "camlpdf";
+      rev = "v2.3.1+satysfi";
+      sha256 = "1s8wcqdkl1alvfcj67lhn3qdz8ikvd1v64f4q6bi4c0qj9lmp30k";
+    };
+  };
+  yojson-with-position = ocamlPackages.buildDunePackage {
+    pname = "yojson-with-position";
+    version = "1.4.2";
+    src = fetchFromGitHub {
+      owner = "gfngfn";
+      repo = "yojson-with-position";
+      rev = "v1.4.2+satysfi";
+      sha256 = "17s5xrnpim54d1apy972b5l08bph4c0m5kzbndk600fl0vnlirnl";
+    };
+    nativeBuildInputs = [ ocamlPackages.cppo ];
+    propagatedBuildInputs = [ ocamlPackages.biniou ];
+    inherit (ocamlPackages.yojson) meta;
+  };
+  ocamlPackages = ocaml-ng.ocamlPackages_4_14;
+in
+ocamlPackages.buildDunePackage rec {
+  pname = "satysfi";
+  version = "0.0.10";
+  src = fetchFromGitHub {
+    owner = "gfngfn";
+    repo = "SATySFi";
+    rev = "v${version}";
+    hash = "sha256-qgVM7ExsKtzNQkZO+I+rcWLj4LSvKL5uyitH7Jg+ns0=";
+    fetchSubmodules = true;
+  };
+
+  preConfigure = ''
+    substituteInPlace src/frontend/main.ml --replace \
+    '/usr/local/share/satysfi"; "/usr/share/satysfi' \
+    $out/share/satysfi
+  '';
+
+  nativeBuildInputs = with ocamlPackages; [
+    menhir
+    cppo
+  ];
+
+  buildInputs =
+    [
+      camlpdf
+      yojson-with-position
+    ]
+    ++ (with ocamlPackages; [
+      menhirLib
+      batteries
+      camlimages
+      core_kernel
+      ppx_deriving
+      uutf
+      omd
+      re
+      otfed
+    ]);
+
+  postInstall = ''
+    mkdir -p $out/share/satysfi/dist/fonts
+    cp -r lib-satysfi/dist/ $out/share/satysfi/
+    cp -r \
+      ${ipaexfont}/share/fonts/opentype/* \
+      ${lmodern}/share/fonts/opentype/public/lm/* \
+      ${lmmath}/share/fonts/opentype/latinmodern-math.otf \
+      ${junicode}/share/fonts/truetype/Junicode-{Bold,BoldItalic,Italic}.ttf \
+      $out/share/satysfi/dist/fonts/
+    cp ${junicode}/share/fonts/truetype/Junicode-Regular.ttf \
+      $out/share/satysfi/dist/fonts/Junicode.ttf
+  '';
+
+  meta = with lib; {
+    homepage = "https://github.com/gfngfn/SATySFi";
+    description = "Statically-typed, functional typesetting system";
+    changelog = "https://github.com/gfngfn/SATySFi/blob/v${version}/CHANGELOG.md";
+    license = licenses.lgpl3Only;
+    maintainers = [ maintainers.mt-caret ];
+    platforms = platforms.all;
+    mainProgram = "satysfi";
+  };
+}
diff --git a/pkgs/tools/typesetting/satysfi/default.nix b/pkgs/tools/typesetting/satysfi/default.nix
deleted file mode 100644
index cfc6ef704b03..000000000000
--- a/pkgs/tools/typesetting/satysfi/default.nix
+++ /dev/null
@@ -1,94 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  ocamlPackages,
-  ipaexfont,
-  junicode,
-  lmodern,
-  lmmath,
-}:
-let
-  camlpdf = ocamlPackages.camlpdf.overrideAttrs {
-    src = fetchFromGitHub {
-      owner = "gfngfn";
-      repo = "camlpdf";
-      rev = "v2.3.1+satysfi";
-      sha256 = "1s8wcqdkl1alvfcj67lhn3qdz8ikvd1v64f4q6bi4c0qj9lmp30k";
-    };
-  };
-  yojson-with-position = ocamlPackages.buildDunePackage {
-    pname = "yojson-with-position";
-    version = "1.4.2";
-    src = fetchFromGitHub {
-      owner = "gfngfn";
-      repo = "yojson-with-position";
-      rev = "v1.4.2+satysfi";
-      sha256 = "17s5xrnpim54d1apy972b5l08bph4c0m5kzbndk600fl0vnlirnl";
-    };
-    nativeBuildInputs = [ ocamlPackages.cppo ];
-    propagatedBuildInputs = [ ocamlPackages.biniou ];
-    inherit (ocamlPackages.yojson) meta;
-  };
-in
-ocamlPackages.buildDunePackage rec {
-  pname = "satysfi";
-  version = "0.0.10";
-  src = fetchFromGitHub {
-    owner = "gfngfn";
-    repo = "SATySFi";
-    rev = "v${version}";
-    hash = "sha256-qgVM7ExsKtzNQkZO+I+rcWLj4LSvKL5uyitH7Jg+ns0=";
-    fetchSubmodules = true;
-  };
-
-  preConfigure = ''
-    substituteInPlace src/frontend/main.ml --replace \
-    '/usr/local/share/satysfi"; "/usr/share/satysfi' \
-    $out/share/satysfi
-  '';
-
-  nativeBuildInputs = with ocamlPackages; [
-    menhir
-    cppo
-  ];
-
-  buildInputs =
-    [
-      camlpdf
-      yojson-with-position
-    ]
-    ++ (with ocamlPackages; [
-      menhirLib
-      batteries
-      camlimages
-      core_kernel
-      ppx_deriving
-      uutf
-      omd
-      re
-      otfed
-    ]);
-
-  postInstall = ''
-    mkdir -p $out/share/satysfi/dist/fonts
-    cp -r lib-satysfi/dist/ $out/share/satysfi/
-    cp -r \
-      ${ipaexfont}/share/fonts/opentype/* \
-      ${lmodern}/share/fonts/opentype/public/lm/* \
-      ${lmmath}/share/fonts/opentype/latinmodern-math.otf \
-      ${junicode}/share/fonts/truetype/Junicode-{Bold,BoldItalic,Italic}.ttf \
-      $out/share/satysfi/dist/fonts/
-    cp ${junicode}/share/fonts/truetype/Junicode-Regular.ttf \
-      $out/share/satysfi/dist/fonts/Junicode.ttf
-  '';
-
-  meta = with lib; {
-    homepage = "https://github.com/gfngfn/SATySFi";
-    description = "Statically-typed, functional typesetting system";
-    changelog = "https://github.com/gfngfn/SATySFi/blob/v${version}/CHANGELOG.md";
-    license = licenses.lgpl3Only;
-    maintainers = [ maintainers.mt-caret ];
-    platforms = platforms.all;
-    mainProgram = "satysfi";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 678148fc1606..58f347938387 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18065,10 +18065,6 @@ with pkgs;
 
   sane-frontends = callPackage ../applications/graphics/sane/frontends.nix { };
 
-  satysfi = callPackage ../tools/typesetting/satysfi {
-    ocamlPackages = ocaml-ng.ocamlPackages_4_14;
-  };
-
   sc-controller = python3Packages.callPackage ../misc/drivers/sc-controller {
     inherit libusb1; # Shadow python.pkgs.libusb1.
   };
