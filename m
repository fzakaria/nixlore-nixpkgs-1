From: "midchildan" <git@midchildan.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] skkDictionaries: replace skk-dicts
Date: Tue, 07 Nov 2023 21:01:18 +0000
Message-ID: <266144.patch.c3d1c9cdf550@nixpkgs.nixlore.dev>
In-Reply-To: <266144@nixpkgs.nixlore.dev>
References: <266144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266144/commits/c3d1c9cdf550c1fe3442d007810fd502ea5d3801
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2411.section.md   |   6 +
 pkgs/development/libraries/libskk/default.nix |   6 +-
 pkgs/tools/inputmethods/fcitx5/fcitx5-skk.nix |   4 +-
 .../ibus-engines/ibus-kkc/default.nix         |   6 +-
 .../inputmethods/skk/skk-dicts/default.nix    | 255 +++++++++++++-----
 pkgs/tools/text/cmigemo/default.nix           |   4 +-
 pkgs/top-level/aliases.nix                    |   1 +
 pkgs/top-level/all-packages.nix               |   2 +-
 8 files changed, 208 insertions(+), 76 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2411.section.md b/nixos/doc/manual/release-notes/rl-2411.section.md
index bce2805f74d4..54b669dfaedf 100644
--- a/nixos/doc/manual/release-notes/rl-2411.section.md
+++ b/nixos/doc/manual/release-notes/rl-2411.section.md
@@ -297,6 +297,12 @@
 
 - `tests.overriding` has its `passthru.tests` restructured as an attribute set instead of a list, making individual tests accessible by their names.
 
+- Package `skk-dict` was split into multiple packages under `skkDictionaries`.
+  If in doubt, try `skkDictionaries.l`. As part of this change, the dictionaries
+  were moved from `$out/share` to `$out/share/skk`. Also, the dictionaries won't
+  be converted to UTF-8 unless the `useUtf8` package option is enabled. UTF-8
+  converted dictionaries will have the .utf8 suffix appended to its filename.
+
 - `vaultwarden` lost the capability to bind to privileged ports. If you rely on
    this behavior, override the systemd unit to allow `CAP_NET_BIND_SERVICE` in
    your local configuration.
diff --git a/pkgs/development/libraries/libskk/default.nix b/pkgs/development/libraries/libskk/default.nix
index 8256f0525bbc..88b1991c5473 100644
--- a/pkgs/development/libraries/libskk/default.nix
+++ b/pkgs/development/libraries/libskk/default.nix
@@ -1,7 +1,7 @@
 { lib, stdenv, fetchFromGitHub,
   libtool, gettext, pkg-config,
   vala, gnome-common, gobject-introspection,
-  libgee, json-glib, skk-dicts, libxkbcommon }:
+  libgee, json-glib, skkDictionaries, libxkbcommon }:
 
 stdenv.mkDerivation rec {
   pname = "libskk";
@@ -14,7 +14,7 @@ stdenv.mkDerivation rec {
     sha256 = "0y279pcgs3jrsi9vzx086xhz9jbz23dqqijp4agygc9ackp9sxy5";
   };
 
-  buildInputs = [ skk-dicts libxkbcommon ];
+  buildInputs = [ libxkbcommon ];
   nativeBuildInputs = [ vala gnome-common gobject-introspection libtool gettext pkg-config ];
   propagatedBuildInputs = [ libgee json-glib ];
 
@@ -26,7 +26,7 @@ stdenv.mkDerivation rec {
   preInstall = ''
     dictDir=$out/share/skk
     mkdir -p $dictDir
-    ln -s ${skk-dicts}/share/SKK-JISYO.L $dictDir/
+    ln -s ${skkDictionaries.l}/share/skk/SKK-JISYO.L $dictDir/
   '';
 
   enableParallelBuilding = true;
diff --git a/pkgs/tools/inputmethods/fcitx5/fcitx5-skk.nix b/pkgs/tools/inputmethods/fcitx5/fcitx5-skk.nix
index 6254073c8f35..ae43cd73e510 100644
--- a/pkgs/tools/inputmethods/fcitx5/fcitx5-skk.nix
+++ b/pkgs/tools/inputmethods/fcitx5/fcitx5-skk.nix
@@ -9,7 +9,7 @@
 , fcitx5-qt
 , libskk
 , qtbase
-, skk-dicts
+, skkDictionaries
 , enableQt ? false
 }:
 
@@ -42,7 +42,7 @@ stdenv.mkDerivation rec {
   cmakeFlags = [
     (lib.cmakeBool "ENABLE_QT" enableQt)
     (lib.cmakeBool "USE_QT6" (lib.versions.major qtbase.version == "6"))
-    "-DSKK_DEFAULT_PATH=${skk-dicts}/share/SKK-JISYO.L"
+    "-DSKK_DEFAULT_PATH=${skkDictionaries.l}/share/skk/SKK-JISYO.L"
   ];
 
   dontWrapQtApps = true;
diff --git a/pkgs/tools/inputmethods/ibus-engines/ibus-kkc/default.nix b/pkgs/tools/inputmethods/ibus-engines/ibus-kkc/default.nix
index fc5bd3d33be3..db57869f8538 100644
--- a/pkgs/tools/inputmethods/ibus-engines/ibus-kkc/default.nix
+++ b/pkgs/tools/inputmethods/ibus-engines/ibus-kkc/default.nix
@@ -1,6 +1,6 @@
 { lib, stdenv, fetchurl
 , vala, intltool, pkg-config
-, libkkc, ibus, skk-dicts
+, libkkc, ibus, skkDictionaries
 , gtk3
 }:
 
@@ -17,10 +17,10 @@ stdenv.mkDerivation rec {
     vala intltool pkg-config
   ];
 
-  buildInputs = [ libkkc ibus skk-dicts gtk3 ];
+  buildInputs = [ libkkc ibus gtk3 ];
 
   postInstall = ''
-    ln -s ${skk-dicts}/share $out/share/skk
+    ln -s ${skkDictionaries.l}/share/skk $out/share/skk
   '';
 
   meta = with lib; {
diff --git a/pkgs/tools/inputmethods/skk/skk-dicts/default.nix b/pkgs/tools/inputmethods/skk/skk-dicts/default.nix
index 7b224cb7d285..d1b6fe0bdce2 100644
--- a/pkgs/tools/inputmethods/skk/skk-dicts/default.nix
+++ b/pkgs/tools/inputmethods/skk/skk-dicts/default.nix
@@ -1,77 +1,202 @@
-{ lib, stdenv, fetchurl, iconv, skktools }:
+{ lib
+, stdenvNoCC
+, fetchFromGitHub
+, nix-update-script
+, nkf
+, skktools
+, useUtf8 ? false
+}:
 
 let
-  # kana to kanji
-  small = fetchurl {
-    url = "https://raw.githubusercontent.com/skk-dev/dict/8b35d07a7d2044d48b063d2774d9f9d00bb7cb48/SKK-JISYO.S";
-    sha256 = "11cjrc8m99hj4xpl2nvzxanlswpapi92vmgk9d6yimdz0jidb6cq";
-  };
-  medium = fetchurl {
-    url = "https://raw.githubusercontent.com/skk-dev/dict/8b35d07a7d2044d48b063d2774d9f9d00bb7cb48/SKK-JISYO.M";
-    sha256 = "0pwjp9qjmn9sq6zc0k6632l7dc2dbjn45585ibckvvl9iwfqqxdp";
-  };
-  large = fetchurl {
-    url = "https://raw.githubusercontent.com/skk-dev/dict/8b35d07a7d2044d48b063d2774d9f9d00bb7cb48/SKK-JISYO.L";
-    sha256 = "0ps0a7sbkryd6hxvphq14i7g5wci4gvr0vraac8ia2ww67a2xbyc";
-  };
+  suffix = lib.optionalString useUtf8 ".utf8";
 
-  # english to japanese
-  edict = fetchurl {
-    url = "https://raw.githubusercontent.com/skk-dev/dict/8b35d07a7d2044d48b063d2774d9f9d00bb7cb48/SKK-JISYO.edict";
-    sha256 = "1vrwnq0vvjn61nijbln6wfinqg93802d2a8d4ad82n692v83b1li";
-  };
-  # misc
-  assoc = fetchurl {
-    url = "https://raw.githubusercontent.com/skk-dev/dict/8b35d07a7d2044d48b063d2774d9f9d00bb7cb48/SKK-JISYO.assoc";
-    sha256 = "1smcbyv6srrhnpl7ic9nqds9nz3g2dgqngmhzkrdlwmvcpvakp1v";
-  };
-in
+  mkDictNameValue =
+    { name
+    , description
+    , license # it's written in the beginning of each file
+    , files ? [ "SKK-JISYO.${name}" ]
+    }: {
+      name = lib.toLower (builtins.replaceStrings [ "." ] [ "_" ] name);
+      value = stdenvNoCC.mkDerivation {
+        pname = "skk-jisyo-" + lib.toLower name;
+        version = "0-unstable-2024-08-28";
 
-stdenv.mkDerivation {
-  pname = "skk-dicts-unstable";
-  version = "2020-03-24";
-  srcs = [ small medium large edict assoc ];
-  nativeBuildInputs = [ iconv skktools ];
+        src = fetchFromGitHub {
+          owner = "skk-dev";
+          repo = "dict";
+          rev = "4eb91a3bbfef70bde940668ec60f3beae291e971";
+          sha256 = "sha256-sWz85Q6Bu2WoKsckSp5SlcuPUQN2mcq+BHMqNXQ/aho=";
+        };
 
-  strictDeps = true;
+        nativeBuildInputs = lib.optionals useUtf8 [ nkf ];
 
-  dontUnpack = true;
+        strictDeps = true;
 
-  installPhase = ''
-    function dictname() {
-      src=$1
-      name=$(basename $src)          # remove dir name
-      dict=$(echo $name | cut -b34-) # remove sha256 prefix
-      echo $dict
-    }
-    mkdir -p $out/share
+        buildPhase = ''
+          runHook preBuild
+        '' + lib.concatMapStrings
+          (file: ''
+            nkf -w ${file} \
+              | LC_ALL=C sed 's/coding: [^ ]\{1,\}/coding: utf-8/' \
+              > ${file + suffix}
+          '')
+          (lib.optionals useUtf8 (map lib.escapeShellArg files)) + ''
+          runHook postBuild
+        '';
 
-    for src in $srcs; do
-      dst=$out/share/$(dictname $src)
-      echo ";;; -*- coding: utf-8 -*-" > $dst  # libskk requires this on the first line
-      iconv -f EUC-JP -t UTF-8 $src | skkdic-expr2 >> $dst
-    done
+        installPhase = ''
+          runHook preInstall
+        '' + lib.concatMapStrings
+          (file: ''
+            install -Dm644 \
+              ${lib.escapeShellArg file} \
+              $out/share/skk/${lib.escapeShellArg (baseNameOf file)}
+          '')
+          (map (file: file + suffix) files) + ''
+          runHook postInstall
+        '';
 
-    # combine .L .edict and .assoc for convenience
-    dst=$out/share/SKK-JISYO.combined
-    echo ";;; -*- coding: utf-8 -*-" > $dst
-    skkdic-expr2 \
-      $out/share/$(dictname ${large}) + \
-      $out/share/$(dictname ${edict}) + \
-      $out/share/$(dictname ${assoc}) >> $dst
-  '';
+        doInstallCheck = true;
+        installCheckPhase = ''
+          emptydict=': 0 candidates$'
+          ${skktools}/bin/skkdic-count /dev/null | grep "$emptydict"
+          ${skktools}/bin/skkdic-count $out/share/skk/* | grep -v "$emptydict"
+        '';
 
-  enableParallelBuilding = true;
+        passthru.updateScript = nix-update-script {
+          extraArgs = ["--version" "branch"];
+        };
 
-  meta = with lib; {
-    description = "Collection of standard SKK dictionaries";
-    longDescription = ''
-      This package provides a collection of standard kana-to-kanji
-      dictionaries for the SKK Japanese input method.
+        meta = with lib; {
+          inherit description license;
+          longDescription = ''
+            This package provides a kana-to-kanji conversion dictionary for the
+            SKK Japanese input method.
+          '';
+          homepage = "https://github.com/skk-dev/dict";
+          maintainers = with maintainers; [ yuriaisaka ];
+          platforms = platforms.all;
+        };
+      };
+    };
+in
+lib.listToAttrs (map mkDictNameValue [
+  {
+    name = "L";
+    description = "The standard SKK dictionary";
+    license = lib.licenses.gpl2Plus;
+  }
+  {
+    name = "S";
+    description = "Small SKK dictionary";
+    license = lib.licenses.gpl2Plus;
+  }
+  {
+    name = "M";
+    description = "Medium sized SKK dictionary";
+    license = lib.licenses.gpl2Plus;
+  }
+  {
+    name = "ML";
+    description = "Medium to large sized SKK dictionary";
+    license = lib.licenses.gpl2Plus;
+  }
+  {
+    name = "jinmei";
+    description = "SKK dictionary for names";
+    license = lib.licenses.gpl2Plus;
+  }
+  {
+    name = "fullname";
+    description = "SKK dictionary for celebrities";
+    license = lib.licenses.gpl2Plus;
+  }
+  {
+    name = "geo";
+    description = "SKK dictionary for locations";
+    license = lib.licenses.gpl2Plus;
+  }
+  {
+    name = "propernoun";
+    description = "SKK dictionary for proper nouns";
+    license = lib.licenses.gpl2Plus;
+  }
+  {
+    name = "station";
+    description = "SKK dictionary for stations";
+    license = lib.licenses.gpl2Plus;
+  }
+  {
+    name = "law";
+    description = "SKK dictionary for legal terms";
+    license = lib.licenses.gpl2Plus;
+  }
+  {
+    name = "okinawa";
+    description = "SKK dictionary for the Okinawan language";
+    license = lib.licenses.publicDomain;
+  }
+  {
+    name = "china_taiwan";
+    description = "SKK dictionary for Chinese & Taiwanese locations";
+    license = lib.licenses.gpl2Plus;
+  }
+  {
+    name = "assoc";
+    description = "SKK dictionary for abbreviated input";
+    license = lib.licenses.gpl2Plus;
+  }
+  {
+    name = "edict";
+    description = "SKK dictionary for English to Japanese translation";
+    license = lib.licenses.cc-by-sa-30;
+  }
+  {
+    name = "zipcode";
+    description = "SKK dictionary for Japanese zipcodes";
+    files = [ "zipcode/SKK-JISYO.zipcode" "zipcode/SKK-JISYO.office.zipcode" ];
+    license = lib.licenses.publicDomain;
+  }
+  {
+    name = "JIS2";
+    description = "SKK dictionary for JIS level 2 kanjis";
+    license = lib.licenses.gpl2Plus;
+  }
+  {
+    name = "JIS3_4";
+    description = "SKK dictionary for JIS level 3 and 4 kanjis";
+    license = lib.licenses.gpl2Plus;
+  }
+  {
+    name = "JIS2004";
+    description = ''
+      A complementary SKK dictionary for JIS3_4 with JIS X 0213:2004 additions"
     '';
-    homepage = "https://github.com/skk-dev/dict";
-    license = licenses.gpl2Plus;
-    maintainers = with maintainers; [ yuriaisaka ];
-    platforms = platforms.all;
-  };
-}
+    license = lib.licenses.gpl2Plus;
+  }
+  {
+    name = "itaiji";
+    description = "SKK dictionary for variant kanjis";
+    license = lib.licenses.publicDomain;
+  }
+  {
+    name = "itaiji.JIS3_4";
+    description = "SKK dictionary for JIS level 3 and 4 variant kanjis";
+    license = lib.licenses.gpl2Plus;
+  }
+  {
+    name = "mazegaki";
+    description = "SKK dictionary for mazegaki";
+    license = lib.licenses.gpl2Plus;
+  }
+  {
+    name = "emoji";
+    description = "SKK dictionary for emojis";
+    license = lib.licenses.unicode-dfs-2016;
+  }
+  {
+    name = "pinyin";
+    description = "SKK dictionary for pinyin to simplified Chinese input";
+    license = lib.licenses.gpl1Plus;
+  }
+])
diff --git a/pkgs/tools/text/cmigemo/default.nix b/pkgs/tools/text/cmigemo/default.nix
index b7b08a762736..74f5a5100d27 100644
--- a/pkgs/tools/text/cmigemo/default.nix
+++ b/pkgs/tools/text/cmigemo/default.nix
@@ -1,6 +1,6 @@
 { lib, stdenv, fetchFromGitHub
 , iconv, nkf, perl, which
-, skk-dicts
+, skkDictionaries
 }:
 
 stdenv.mkDerivation {
@@ -17,7 +17,7 @@ stdenv.mkDerivation {
   nativeBuildInputs = [ iconv nkf perl which ];
 
   postUnpack = ''
-    cp ${skk-dicts}/share/SKK-JISYO.L source/dict/
+    cp ${skkDictionaries.l}/share/skk/SKK-JISYO.L source/dict/
   '';
 
   patches = [ ./no-http-tool-check.patch ];
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index e5d2e936717d..a851a06b97b5 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1449,6 +1449,7 @@ mapAliases {
   shipyard = jumppad; # Added 2023-06-06
   signumone-ks = throw "signumone-ks has been removed from nixpkgs because the developers stopped offering the binaries"; # Added 2023-08-17
   simplenote = throw "'simplenote' has been removed because it is no longer maintained and insecure"; # Added 2023-10-09
+  skk-dicts = throw "'skk-dicts' has been split into multiple packages under 'skkDictionaries'"; # Added 2023-11-08
   sky = throw "'sky' has been removed because its upstream website disappeared"; # Added 2024-07-21
   SkypeExport = skypeexport; # Added 2024-06-12
   slack-dark = slack; # Added 2020-03-27
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d51f46347610..76d6fb2ac284 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6502,7 +6502,7 @@ with pkgs;
   netplan = callPackage ../tools/admin/netplan { };
 
   skktools = callPackage ../tools/inputmethods/skk/skktools { };
-  skk-dicts = callPackage ../tools/inputmethods/skk/skk-dicts { };
+  skkDictionaries = callPackages ../tools/inputmethods/skk/skk-dicts { };
 
   libkkc-data = callPackage ../data/misc/libkkc-data { };
 
