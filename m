From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] treewide: move fonts to pkgs/by-name
Date: Fri, 03 Jan 2025 22:20:19 +0000
Message-ID: <370731.patch.f72531b3e957@nixpkgs.nixlore.dev>
In-Reply-To: <370731@nixpkgs.nixlore.dev>
References: <370731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370731/commits/f72531b3e9572d9df5783b161d1f7c55159a90fc
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../an/ankacoder-condensed/package.nix        |  33 +++++
 pkgs/by-name/an/ankacoder/package.nix         |  33 +++++
 pkgs/by-name/ar/arphic-ukai/package.nix       |  42 ++++++
 pkgs/by-name/ar/arphic-uming/package.nix      |  42 ++++++
 pkgs/by-name/fi/fira-code-symbols/package.nix |  35 +++++
 pkgs/by-name/fi/fira-code/package.nix         |  41 ++++++
 pkgs/by-name/ha/hackgen-font/package.nix      |  31 +++++
 pkgs/by-name/ha/hackgen-nf-font/package.nix   |  31 +++++
 pkgs/by-name/in/inconsolata-lgc/package.nix   |  60 +++++++++
 pkgs/by-name/in/inconsolata/package.nix       |  33 +++++
 pkgs/by-name/in/input-fonts/package.nix       | 114 ++++++++++++++++
 pkgs/by-name/jo/joypixels/package.nix         | 127 ++++++++++++++++++
 pkgs/by-name/na/navilu-font/package.nix       |  36 +++++
 pkgs/by-name/pa/paratype-pt-mono/package.nix  |  41 ++++++
 pkgs/by-name/pa/paratype-pt-sans/package.nix  |  41 ++++++
 pkgs/by-name/pa/paratype-pt-serif/package.nix |  41 ++++++
 pkgs/by-name/pr/profont/package.nix           |  52 +++++++
 pkgs/by-name/ta/tai-ahom/package.nix          |  33 +++++
 pkgs/data/fonts/ankacoder/condensed.nix       |  33 -----
 pkgs/data/fonts/ankacoder/default.nix         |  33 -----
 pkgs/data/fonts/arphic/default.nix            |  82 -----------
 pkgs/data/fonts/fira-code/default.nix         |  41 ------
 pkgs/data/fonts/fira-code/symbols.nix         |  35 -----
 pkgs/data/fonts/hackgen/default.nix           |  31 -----
 pkgs/data/fonts/hackgen/nerdfont.nix          |  31 -----
 pkgs/data/fonts/inconsolata/default.nix       |  33 -----
 pkgs/data/fonts/inconsolata/lgc.nix           |  60 ---------
 pkgs/data/fonts/input-fonts/default.nix       | 114 ----------------
 pkgs/data/fonts/joypixels/default.nix         | 127 ------------------
 pkgs/data/fonts/navilu/default.nix            |  36 -----
 pkgs/data/fonts/paratype-pt/mono.nix          |  41 ------
 pkgs/data/fonts/paratype-pt/sans.nix          |  41 ------
 pkgs/data/fonts/paratype-pt/serif.nix         |  41 ------
 pkgs/data/fonts/profont/default.nix           |  52 -------
 pkgs/data/fonts/tai-languages/default.nix     |  38 ------
 pkgs/top-level/all-packages.nix               |  31 -----
 36 files changed, 866 insertions(+), 900 deletions(-)
 create mode 100644 pkgs/by-name/an/ankacoder-condensed/package.nix
 create mode 100644 pkgs/by-name/an/ankacoder/package.nix
 create mode 100644 pkgs/by-name/ar/arphic-ukai/package.nix
 create mode 100644 pkgs/by-name/ar/arphic-uming/package.nix
 create mode 100644 pkgs/by-name/fi/fira-code-symbols/package.nix
 create mode 100644 pkgs/by-name/fi/fira-code/package.nix
 create mode 100644 pkgs/by-name/ha/hackgen-font/package.nix
 create mode 100644 pkgs/by-name/ha/hackgen-nf-font/package.nix
 create mode 100644 pkgs/by-name/in/inconsolata-lgc/package.nix
 create mode 100644 pkgs/by-name/in/inconsolata/package.nix
 create mode 100644 pkgs/by-name/in/input-fonts/package.nix
 create mode 100644 pkgs/by-name/jo/joypixels/package.nix
 create mode 100644 pkgs/by-name/na/navilu-font/package.nix
 create mode 100644 pkgs/by-name/pa/paratype-pt-mono/package.nix
 create mode 100644 pkgs/by-name/pa/paratype-pt-sans/package.nix
 create mode 100644 pkgs/by-name/pa/paratype-pt-serif/package.nix
 create mode 100644 pkgs/by-name/pr/profont/package.nix
 create mode 100644 pkgs/by-name/ta/tai-ahom/package.nix
 delete mode 100644 pkgs/data/fonts/ankacoder/condensed.nix
 delete mode 100644 pkgs/data/fonts/ankacoder/default.nix
 delete mode 100644 pkgs/data/fonts/arphic/default.nix
 delete mode 100644 pkgs/data/fonts/fira-code/default.nix
 delete mode 100644 pkgs/data/fonts/fira-code/symbols.nix
 delete mode 100644 pkgs/data/fonts/hackgen/default.nix
 delete mode 100644 pkgs/data/fonts/hackgen/nerdfont.nix
 delete mode 100644 pkgs/data/fonts/inconsolata/default.nix
 delete mode 100644 pkgs/data/fonts/inconsolata/lgc.nix
 delete mode 100644 pkgs/data/fonts/input-fonts/default.nix
 delete mode 100644 pkgs/data/fonts/joypixels/default.nix
 delete mode 100644 pkgs/data/fonts/navilu/default.nix
 delete mode 100644 pkgs/data/fonts/paratype-pt/mono.nix
 delete mode 100644 pkgs/data/fonts/paratype-pt/sans.nix
 delete mode 100644 pkgs/data/fonts/paratype-pt/serif.nix
 delete mode 100644 pkgs/data/fonts/profont/default.nix
 delete mode 100644 pkgs/data/fonts/tai-languages/default.nix

diff --git a/pkgs/by-name/an/ankacoder-condensed/package.nix b/pkgs/by-name/an/ankacoder-condensed/package.nix
new file mode 100644
index 000000000000..ebcd69d68ee0
--- /dev/null
+++ b/pkgs/by-name/an/ankacoder-condensed/package.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchzip,
+}:
+
+stdenvNoCC.mkDerivation rec {
+  pname = "ankacoder-condensed";
+  version = "1.100";
+
+  src = fetchzip {
+    url = "https://storage.googleapis.com/google-code-archive-downloads/v2/code.google.com/anka-coder-fonts/AnkaCoderCondensed.${version}.zip";
+    stripRoot = false;
+    hash = "sha256-NHrkV4Sb7i+DC4e4lToEYzah3pI+sKyYf2rGbhWj7iY=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share/fonts/truetype
+    cp *.ttf $out/share/fonts/truetype
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "Anka/Coder Condensed font";
+    homepage = "https://code.google.com/archive/p/anka-coder-fonts";
+    license = licenses.ofl;
+    maintainers = [ ];
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/by-name/an/ankacoder/package.nix b/pkgs/by-name/an/ankacoder/package.nix
new file mode 100644
index 000000000000..f11a8dda67c5
--- /dev/null
+++ b/pkgs/by-name/an/ankacoder/package.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchzip,
+}:
+
+stdenvNoCC.mkDerivation rec {
+  pname = "ankacoder";
+  version = "1.100";
+
+  src = fetchzip {
+    url = "https://storage.googleapis.com/google-code-archive-downloads/v2/code.google.com/anka-coder-fonts/AnkaCoder.${version}.zip";
+    stripRoot = false;
+    hash = "sha256-14ItaSQ/fO/WDq0O4SXGWnZgiM0kayJrWQgsKb7bsyY=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share/fonts/truetype
+    cp *.ttf $out/share/fonts/truetype
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "Anka/Coder fonts";
+    homepage = "https://code.google.com/archive/p/anka-coder-fonts";
+    license = licenses.ofl;
+    maintainers = [ ];
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/by-name/ar/arphic-ukai/package.nix b/pkgs/by-name/ar/arphic-ukai/package.nix
new file mode 100644
index 000000000000..6df92965f5ef
--- /dev/null
+++ b/pkgs/by-name/ar/arphic-ukai/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  mkfontdir,
+  mkfontscale,
+}:
+
+stdenvNoCC.mkDerivation rec {
+  pname = "arphic-ukai";
+  version = "0.2.20080216.2";
+
+  src = fetchurl {
+    url = "mirror://ubuntu/pool/main/f/fonts-${pname}/fonts-${pname}_${version}.orig.tar.bz2";
+    hash = "sha256-tJaNc1GfT4dH6FVI+4XSG2Zdob8bqQCnxJmXbmqK49I=";
+  };
+
+  nativeBuildInputs = [
+    mkfontscale
+    mkfontdir
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    install -D -v ukai.ttc $out/share/fonts/truetype/arphic-ukai.ttc
+    cd $out/share/fonts
+    mkfontdir
+    mkfontscale
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "CJK Unicode font Kai style";
+    homepage = "https://www.freedesktop.org/wiki/Software/CJKUnifonts/";
+
+    license = licenses.arphicpl;
+    maintainers = [ maintainers.changlinli ];
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/by-name/ar/arphic-uming/package.nix b/pkgs/by-name/ar/arphic-uming/package.nix
new file mode 100644
index 000000000000..3d23d2e3c1ce
--- /dev/null
+++ b/pkgs/by-name/ar/arphic-uming/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  mkfontdir,
+  mkfontscale,
+}:
+
+stdenvNoCC.mkDerivation rec {
+  pname = "arphic-uming";
+  version = "0.2.20080216.2";
+
+  src = fetchurl {
+    url = "mirror://ubuntu/pool/main/f/fonts-${pname}/fonts-${pname}_${version}.orig.tar.bz2";
+    hash = "sha256-48GeBOp6VltKz/bx5CSAhNLhB1LjBb991sdugIYNwds=";
+  };
+
+  nativeBuildInputs = [
+    mkfontscale
+    mkfontdir
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    install -D -v uming.ttc $out/share/fonts/truetype/arphic-uming.ttc
+    cd $out/share/fonts
+    mkfontdir
+    mkfontscale
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "CJK Unicode font Ming style";
+    homepage = "https://www.freedesktop.org/wiki/Software/CJKUnifonts/";
+
+    license = licenses.arphicpl;
+    maintainers = [ maintainers.changlinli ];
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/by-name/fi/fira-code-symbols/package.nix b/pkgs/by-name/fi/fira-code-symbols/package.nix
new file mode 100644
index 000000000000..09c9fc812590
--- /dev/null
+++ b/pkgs/by-name/fi/fira-code-symbols/package.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchzip,
+}:
+
+stdenvNoCC.mkDerivation {
+  pname = "fira-code-symbols";
+  version = "20160811";
+
+  src = fetchzip {
+    url = "https://github.com/tonsky/FiraCode/files/412440/FiraCode-Regular-Symbol.zip";
+    hash = "sha256-7y51blEn0Osf8azytK08zJgtfVX/CIWQkiOoRzYKIa4=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm644 *.otf -t $out/share/fonts/opentype
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "FiraCode unicode ligature glyphs in private use area";
+    longDescription = ''
+      FiraCode uses ligatures, which some editors don’t support.
+      This addition adds them as glyphs to the private unicode use area.
+      See https://github.com/tonsky/FiraCode/issues/211.
+    '';
+    license = licenses.ofl;
+    maintainers = [ ];
+    homepage = "https://github.com/tonsky/FiraCode/issues/211#issuecomment-239058632";
+  };
+}
diff --git a/pkgs/by-name/fi/fira-code/package.nix b/pkgs/by-name/fi/fira-code/package.nix
new file mode 100644
index 000000000000..66ca9f0050a2
--- /dev/null
+++ b/pkgs/by-name/fi/fira-code/package.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchzip,
+  useVariableFont ? true,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "fira-code";
+  version = "6.2";
+
+  src = fetchzip {
+    url = "https://github.com/tonsky/FiraCode/releases/download/${finalAttrs.version}/Fira_Code_v${finalAttrs.version}.zip";
+    stripRoot = false;
+    hash = "sha256-UHOwZL9WpCHk6vZaqI/XfkZogKgycs5lWg1p0XdQt0A=";
+  };
+
+  # only extract the variable font because everything else is a duplicate
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm644 -t $out/share/fonts/truetype ${
+      if useVariableFont then "variable_ttf/*-VF.ttf" else "ttf/*.ttf"
+    }
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    homepage = "https://github.com/tonsky/FiraCode";
+    description = "Monospace font with programming ligatures";
+    longDescription = ''
+      Fira Code is a monospace font extending the Fira Mono font with
+      a set of ligatures for common programming multi-character
+      combinations.
+    '';
+    license = licenses.ofl;
+    maintainers = [ maintainers.rycee ];
+    platforms = platforms.all;
+  };
+})
diff --git a/pkgs/by-name/ha/hackgen-font/package.nix b/pkgs/by-name/ha/hackgen-font/package.nix
new file mode 100644
index 000000000000..9517dba23096
--- /dev/null
+++ b/pkgs/by-name/ha/hackgen-font/package.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchzip,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "hackgen-font";
+  version = "2.10.0";
+
+  src = fetchzip {
+    url = "https://github.com/yuru7/HackGen/releases/download/v${finalAttrs.version}/HackGen_v${finalAttrs.version}.zip";
+    hash = "sha256-cIFrYfjPLspXYfaiITmlIMes6dP9fwjJ59wD9FLO0OU=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm644 *.ttf -t $out/share/fonts/hackgen
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Composite font of Hack and GenJyuu-Goghic";
+    homepage = "https://github.com/yuru7/HackGen";
+    license = lib.licenses.ofl;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ natsukium ];
+  };
+})
diff --git a/pkgs/by-name/ha/hackgen-nf-font/package.nix b/pkgs/by-name/ha/hackgen-nf-font/package.nix
new file mode 100644
index 000000000000..ad5e207356c1
--- /dev/null
+++ b/pkgs/by-name/ha/hackgen-nf-font/package.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchzip,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "hackgen-nf-font";
+  version = "2.10.0";
+
+  src = fetchzip {
+    url = "https://github.com/yuru7/HackGen/releases/download/v${finalAttrs.version}/HackGen_NF_v${finalAttrs.version}.zip";
+    hash = "sha256-n0ibIzNIy5tUdC0QEWRRW4S5Byih39agW2IxCiqTLoQ=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm644 *.ttf -t $out/share/fonts/hackgen-nf
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Composite font of Hack, GenJyuu-Gothic and nerd-fonts";
+    homepage = "https://github.com/yuru7/HackGen";
+    license = lib.licenses.ofl;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ natsukium ];
+  };
+})
diff --git a/pkgs/by-name/in/inconsolata-lgc/package.nix b/pkgs/by-name/in/inconsolata-lgc/package.nix
new file mode 100644
index 000000000000..a32b0247cefd
--- /dev/null
+++ b/pkgs/by-name/in/inconsolata-lgc/package.nix
@@ -0,0 +1,60 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fontforge,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "inconsolata-lgc";
+  version = "1.3";
+
+  src = fetchFromGitHub {
+    owner = "MihailJP";
+    repo = "Inconsolata-LGC";
+    rev = "8adfef7a7316fcd2e9a5857054c7cdb2babeb35d";
+    sha256 = "0dqjj3mlc28s8ljnph6l086b4j9r5dly4fldq59crycwys72zzai";
+  };
+
+  nativeBuildInputs = [ fontforge ];
+
+  installPhase = ''
+    find . -name '*.ttf' -exec install -m444 -Dt $out/share/fonts/truetype {} \;
+    find . -name '*.otf' -exec install -m444 -Dt $out/share/fonts/opentype {} \;
+    install -m444 -Dt $out/share/doc/${pname}-${version} LICENSE README
+  '';
+
+  meta = with lib; {
+    description = "Fork of Inconsolata font, with proper support of Cyrillic and Greek";
+    longDescription = ''
+      Inconsolata is one of the most suitable font for programmers created by Raph
+      Levien. Since the original Inconsolata does not contain Cyrillic alphabet,
+      it was slightly inconvenient for not a few programmers from Russia.
+
+      Inconsolata LGC is a modified version of Inconsolata with added the Cyrillic
+      alphabet which directly descends from Inconsolata Hellenic supporting modern
+      Greek.
+
+      Inconsolata LGC is licensed under SIL OFL.
+
+
+      Inconsolata LGC changes:
+      * Cyrillic glyphs added.
+      * Italic and Bold font added.
+
+      Changes inherited from Inconsolata Hellenic:
+      * Greek glyphs.
+
+      Changes inherited from Inconsolata-dz:
+      * Straight quotation marks.
+    '';
+
+    # See `License.txt' for details.
+    license = licenses.ofl;
+    homepage = "https://github.com/MihailJP/Inconsolata-LGC";
+    maintainers = with maintainers; [
+      avnik
+      rht
+    ];
+  };
+}
diff --git a/pkgs/by-name/in/inconsolata/package.nix b/pkgs/by-name/in/inconsolata/package.nix
new file mode 100644
index 000000000000..a2493ed2d227
--- /dev/null
+++ b/pkgs/by-name/in/inconsolata/package.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+}:
+
+stdenv.mkDerivation {
+  pname = "inconsolata";
+  version = "3.001";
+
+  src = fetchFromGitHub {
+    owner = "google";
+    repo = "fonts";
+    rev = "0f203e3740b5eb77e0b179dff1e5869482676782";
+    sha256 = "sha256-Q8eUJ0mkoB245Ifz5ulxx61x4+AqKhG0uqhWF2nSLpw=";
+  };
+
+  installPhase = ''
+    install -m644 --target $out/share/fonts/truetype/inconsolata -D $src/ofl/inconsolata/static/*.ttf
+  '';
+
+  meta = with lib; {
+    homepage = "https://www.levien.com/type/myfonts/inconsolata.html";
+    description = "Monospace font for both screen and print";
+    maintainers = with maintainers; [
+      appsforartists
+      mikoim
+      raskin
+    ];
+    license = licenses.ofl;
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/by-name/in/input-fonts/package.nix b/pkgs/by-name/in/input-fonts/package.nix
new file mode 100644
index 000000000000..93d329782967
--- /dev/null
+++ b/pkgs/by-name/in/input-fonts/package.nix
@@ -0,0 +1,114 @@
+{
+  lib,
+  stdenv,
+  fetchzip,
+  python3,
+  config,
+  acceptLicense ? config.input-fonts.acceptLicense or false,
+  parallel,
+  writeShellApplication,
+}:
+
+let
+
+  throwLicense = throw ''
+    Input is available free of charge for private/unpublished usage. This includes things like your personal coding app or for composing plain text documents.
+    To use it, you need to agree to its license: https://input.djr.com/license/
+
+    You can express acceptance by setting acceptLicense to true in your
+    configuration. Note that this is not a free license so it requires allowing
+    unfree licenses.
+
+    configuration.nix:
+      nixpkgs.config.allowUnfree = true;
+      nixpkgs.config.input-fonts.acceptLicense = true;
+
+    config.nix:
+      allowUnfree = true;
+      input-fonts.acceptLicense = true;
+
+    If you would like to support this project, consider purchasing a license at <http://input.djr.com/buy>.
+  '';
+
+  releaseDate = "2015-06-24";
+
+in
+
+stdenv.mkDerivation rec {
+  pname = "input-fonts";
+  version = "1.2";
+
+  src =
+    assert !acceptLicense -> throwLicense;
+    fetchzip {
+      name = "input-fonts-${version}";
+      # Add .zip parameter so that zip unpackCmd can match it.
+      url = "https://input.djr.com/build/?fontSelection=whole&a=0&g=0&i=0&l=0&zero=0&asterisk=0&braces=0&preset=default&line-height=1.2&accept=I+do&email=&.zip";
+      sha256 = "BESZ4Bjgm2hvQ7oPpMvYSlE8EqvQjqHZtXWIovqyIzA=";
+      stripRoot = false;
+
+      # Reset the timestamp to release date for determinism.
+      postFetch =
+        let
+          ttf-fixup = writeShellApplication {
+            name = "ttf-fixup";
+            runtimeInputs = [ python3.pkgs.fonttools ];
+            text = ''
+              if [ $# != 1 ]; then
+                echo "Usage: $0 <file.ttf>: Resets timestamp on <file.ttf> for determinism" >&2
+                exit 1
+              fi
+
+              ttf_file="$1"
+              ttx_file=$(dirname "$ttf_file")/$(basename "$ttf_file" .ttf).ttx
+              ttx "$ttf_file"
+              rm "$ttf_file"
+              touch -m -t ${builtins.replaceStrings [ "-" ] [ "" ] releaseDate}0000 "$ttx_file"
+              ttx --recalc-timestamp "$ttx_file"
+              rm "$ttx_file"
+            '';
+          };
+        in
+        ''
+          find $out/Input_Fonts -type f -name '*.ttf' -print0 | ${lib.getExe parallel} -0 -j $NIX_BUILD_CORES ${lib.getExe ttf-fixup} {}
+        '';
+    };
+
+  dontConfigure = true;
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share/fonts/truetype
+    find Input_Fonts -name "*.ttf" -exec cp -a {} "$out"/share/fonts/truetype/ \;
+    mkdir -p "$out"/share/doc
+    cp -a *.txt "$out"/share/doc/
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "Fonts for Code, from Font Bureau";
+    longDescription = ''
+      Input is a font family designed for computer programming, data,
+      and text composition. It was designed by David Jonathan Ross
+      between 2012 and 2014 and published by The Font Bureau. It
+      contains a wide array of styles so you can fine-tune the
+      typography that works best in your editing environment.
+
+      Input Mono is a monospaced typeface, where all characters occupy
+      a fixed width. Input Sans and Serif are proportional typefaces
+      that are designed with all of the features of a good monospace —
+      generous spacing, large punctuation, and easily distinguishable
+      characters — but without the limitations of a fixed width.
+    '';
+    homepage = "https://input.djr.com/";
+    license = licenses.unfree;
+    maintainers = with maintainers; [
+      jtojnar
+      romildo
+    ];
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/by-name/jo/joypixels/package.nix b/pkgs/by-name/jo/joypixels/package.nix
new file mode 100644
index 000000000000..a10092eecd57
--- /dev/null
+++ b/pkgs/by-name/jo/joypixels/package.nix
@@ -0,0 +1,127 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  config,
+  acceptLicense ? config.joypixels.acceptLicense or false,
+}:
+
+let
+  inherit (stdenv.hostPlatform.parsed) kernel;
+
+  systemSpecific =
+    {
+      darwin = rec {
+        systemTag = "nix-darwin";
+        capitalized = systemTag;
+        fontFile = "JoyPixels-SBIX.ttf";
+      };
+    }
+    .${kernel.name} or rec {
+      systemTag = "nixos";
+      capitalized = "NixOS";
+      fontFile = "joypixels-android.ttf";
+    };
+
+  joypixels-free-license = with systemSpecific; {
+    spdxId = "LicenseRef-JoyPixels-Free";
+    fullName = "JoyPixels Free License Agreement";
+    url = "https://cdn.joypixels.com/free-license.pdf";
+    free = false;
+  };
+
+  joypixels-license-appendix = with systemSpecific; {
+    spdxId = "LicenseRef-JoyPixels-NixOS-Appendix";
+    fullName = "JoyPixels ${capitalized} License Appendix";
+    url = "https://cdn.joypixels.com/distributions/${systemTag}/appendix/joypixels-license-appendix.pdf";
+    free = false;
+  };
+
+  throwLicense = throw ''
+    Use of the JoyPixels font requires acceptance of the license.
+      - ${joypixels-free-license.fullName} [1]
+      - ${joypixels-license-appendix.fullName} [2]
+
+    You can express acceptance by setting acceptLicense to true in your
+    configuration. Note that this is not a free license so it requires allowing
+    unfree licenses.
+
+    configuration.nix:
+      nixpkgs.config.allowUnfreePredicate = pkg:
+        builtins.elem (lib.getName pkg) [
+          "joypixels"
+        ];
+      nixpkgs.config.joypixels.acceptLicense = true;
+
+    config.nix:
+      allowUnfreePredicate = pkg: builtins.elem (lib.getName pkg) [
+        "joypixels"
+      ];
+      joypixels.acceptLicense = true;
+
+    [1]: ${joypixels-free-license.url}
+    [2]: ${joypixels-license-appendix.url}
+  '';
+
+in
+
+stdenv.mkDerivation rec {
+  pname = "joypixels";
+  version = "9.0.0";
+
+  src =
+    assert !acceptLicense -> throwLicense;
+    with systemSpecific;
+    fetchurl {
+      name = fontFile;
+      url = "https://cdn.joypixels.com/distributions/${systemTag}/font/${version}/${fontFile}";
+      sha256 =
+        {
+          darwin = "sha256-muUxXzz8BePyPsiZocYvM0ebM1H+u84ysN5YUvsMLiU=";
+        }
+        .${kernel.name} or "sha256-pmGsVgYSK/c5OlhOXhNlRBs/XppMXmsHcZeSmIkuED4=";
+    };
+
+  dontUnpack = true;
+
+  installPhase = with systemSpecific; ''
+    runHook preInstall
+
+    install -Dm644 $src $out/share/fonts/truetype/${fontFile}
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "Finest emoji you can use legally (formerly EmojiOne)";
+    longDescription = ''
+      Updated for 2024! JoyPixels 9.0 includes 3,820 originally crafted icon
+      designs and is 100% Unicode 15.1 compatible. We offer the largest
+      selection of files ranging from png, svg, iconjar, and fonts (sprites
+      available upon request).
+    '';
+    homepage = "https://www.joypixels.com/fonts";
+    hydraPlatforms = [ ]; # Just a binary file download, nothing to cache.
+    license =
+      let
+        free-license = joypixels-free-license;
+        appendix = joypixels-license-appendix;
+      in
+      with systemSpecific;
+      {
+        spdxId = "LicenseRef-JoyPixels-Free-with-${capitalized}-Appendix";
+        fullName = "${free-license.fullName} with ${appendix.fullName}";
+        url = free-license.url;
+        appendixUrl = appendix.url;
+        free = false;
+        redistributable = true;
+      };
+    maintainers = with maintainers; [
+      toonn
+      jtojnar
+    ];
+    # Not quite accurate since it's a font, not a program, but clearly
+    # indicates we're not actually building it from source.
+    sourceProvenance = [ sourceTypes.binaryNativeCode ];
+  };
+}
diff --git a/pkgs/by-name/na/navilu-font/package.nix b/pkgs/by-name/na/navilu-font/package.nix
new file mode 100644
index 000000000000..4d9ba79067e9
--- /dev/null
+++ b/pkgs/by-name/na/navilu-font/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  fontforge,
+}:
+
+stdenvNoCC.mkDerivation rec {
+  pname = "navilu-font";
+  version = "1.2";
+
+  src = fetchFromGitHub {
+    owner = "aravindavk";
+    repo = "Navilu";
+    rev = "v${version}";
+    sha256 = "1vm6n04siaa0zf6jzp5s2gzgr2qxs3vdnmcmg4dcy07py2kd2fla";
+  };
+
+  nativeBuildInputs = [ fontforge ];
+
+  dontConfigure = true;
+
+  preBuild = "patchShebangs generate.pe";
+
+  installPhase = "install -Dm444 -t $out/share/fonts/truetype/ Navilu.ttf";
+
+  meta =
+    with lib;
+    src.meta
+    // {
+      description = "Kannada handwriting font";
+      license = licenses.gpl3Plus;
+      platforms = platforms.all;
+      maintainers = with maintainers; [ ehmry ];
+    };
+}
diff --git a/pkgs/by-name/pa/paratype-pt-mono/package.nix b/pkgs/by-name/pa/paratype-pt-mono/package.nix
new file mode 100644
index 000000000000..f42b680b174f
--- /dev/null
+++ b/pkgs/by-name/pa/paratype-pt-mono/package.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchzip,
+}:
+
+stdenvNoCC.mkDerivation rec {
+  pname = "paratype-pt-mono";
+  version = "2.005";
+
+  src = fetchzip {
+    urls = [
+      "https://company.paratype.com/system/attachments/631/original/ptmono.zip"
+      "http://rus.paratype.ru/system/attachments/631/original/ptmono.zip"
+    ];
+    stripRoot = false;
+    hash = "sha256-mfDAu/KGelC6wZpUCrUrLVZKo+XiKNBqcpMI8tH2tMw=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm644 *.ttf -t $out/share/fonts/truetype
+    install -Dm644 *.txt -t $out/share/doc/paratype
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    homepage = "http://www.paratype.ru/public/";
+    description = "Open Paratype font";
+
+    license = "Open Paratype license";
+    # no commercial distribution of the font on its own
+    # must rename on modification
+    # http://www.paratype.ru/public/pt_openlicense.asp
+
+    platforms = platforms.all;
+    maintainers = with maintainers; [ raskin ];
+  };
+}
diff --git a/pkgs/by-name/pa/paratype-pt-sans/package.nix b/pkgs/by-name/pa/paratype-pt-sans/package.nix
new file mode 100644
index 000000000000..ee5dbaa08811
--- /dev/null
+++ b/pkgs/by-name/pa/paratype-pt-sans/package.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchzip,
+}:
+
+stdenvNoCC.mkDerivation rec {
+  pname = "paratype-pt-sans";
+  version = "2.005";
+
+  src = fetchzip {
+    urls = [
+      "https://company.paratype.com/system/attachments/629/original/ptsans.zip"
+      "http://rus.paratype.ru/system/attachments/629/original/ptsans.zip"
+    ];
+    stripRoot = false;
+    hash = "sha256-34TqYXtWzkAstaGQBhJy+/hVk5tg6ZvHZ/kvUroWVLs=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm644 *.ttf -t $out/share/fonts/truetype
+    install -Dm644 *.txt -t $out/share/doc/paratype
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    homepage = "http://www.paratype.ru/public/";
+    description = "Open Paratype font";
+
+    license = "Open Paratype license";
+    # no commercial distribution of the font on its own
+    # must rename on modification
+    # http://www.paratype.ru/public/pt_openlicense.asp
+
+    platforms = platforms.all;
+    maintainers = with maintainers; [ raskin ];
+  };
+}
diff --git a/pkgs/by-name/pa/paratype-pt-serif/package.nix b/pkgs/by-name/pa/paratype-pt-serif/package.nix
new file mode 100644
index 000000000000..cd825742c71c
--- /dev/null
+++ b/pkgs/by-name/pa/paratype-pt-serif/package.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchzip,
+}:
+
+stdenvNoCC.mkDerivation rec {
+  pname = "paratype-pt-serif";
+  version = "2.005";
+
+  src = fetchzip {
+    urls = [
+      "https://company.paratype.com/system/attachments/634/original/ptserif.zip"
+      "http://rus.paratype.ru/system/attachments/634/original/ptserif.zip"
+    ];
+    stripRoot = false;
+    hash = "sha256-4L3t5NEHmj975fn8eBAkRUO1OL0xseNp9g7k7tt/O2c=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm644 *.ttf -t $out/share/fonts/truetype
+    install -Dm644 *.txt -t $out/share/doc/paratype
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    homepage = "http://www.paratype.ru/public/";
+    description = "Open Paratype font";
+
+    license = "Open Paratype license";
+    # no commercial distribution of the font on its own
+    # must rename on modification
+    # http://www.paratype.ru/public/pt_openlicense.asp
+
+    platforms = platforms.all;
+    maintainers = with maintainers; [ raskin ];
+  };
+}
diff --git a/pkgs/by-name/pr/profont/package.nix b/pkgs/by-name/pr/profont/package.nix
new file mode 100644
index 000000000000..146baa6231d4
--- /dev/null
+++ b/pkgs/by-name/pr/profont/package.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  stdenv,
+  fetchzip,
+  xorg,
+}:
+
+stdenv.mkDerivation {
+  pname = "profont";
+  version = "2019-11";
+
+  # Note: stripRoot doesn't work because the archive
+  # contains the metadata directory `__MACOSX`.
+  src =
+    fetchzip {
+      url = "https://tobiasjung.name/downloadfile.php?file=profont-x11.zip";
+      sha256 = "12dbm87wvcpmn7nzgzwlk45cybp091diara8blqm6129ps27z6kb";
+      stripRoot = false;
+    }
+    + "/profont-x11";
+
+  srcOtb =
+    fetchzip {
+      url = "https://tobiasjung.name/downloadfile.php?file=profont-otb.zip";
+      sha256 = "18rfhfqrsj3510by0w1a7ak5as6r2cxh8xv02xc1y30mfa6g24x6";
+      stripRoot = false;
+    }
+    + "/profont-otb";
+
+  dontBuild = true;
+
+  nativeBuildInputs = [ xorg.mkfontscale ];
+
+  installPhase = ''
+    mkdir -p "$out/share/fonts/misc"
+    for f in *.pcf; do
+      gzip -n -9 -c "$f" > "$out/share/fonts/misc/$f.gz"
+    done
+    install -D -m 644 LICENSE -t "$out/share/doc/$pname"
+    install -D -m 644 "$srcOtb/profontn.otb" -t $out/share/fonts/misc
+    mkfontdir "$out/share/fonts/misc"
+  '';
+
+  meta = with lib; {
+    homepage = "https://tobiasjung.name/profont/";
+    description = "Monospaced font created to be a most readable font for programming";
+    maintainers = with maintainers; [ myrl ];
+    license = licenses.mit;
+    platforms = platforms.all;
+  };
+
+}
diff --git a/pkgs/by-name/ta/tai-ahom/package.nix b/pkgs/by-name/ta/tai-ahom/package.nix
new file mode 100644
index 000000000000..b588cadc1292
--- /dev/null
+++ b/pkgs/by-name/ta/tai-ahom/package.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+}:
+
+stdenvNoCC.mkDerivation {
+  pname = "tai-ahom";
+  version = "unstable-2015-07-06";
+
+  src = fetchurl {
+    url = "https://github.com/enabling-languages/tai-languages/raw/b57a3ea4589af69bb8e87c6c4bb7cd367b52f0b7/ahom/.fonts/ttf/.original/AhomUnicode_FromMartin.ttf";
+    hash = "sha256-U1vcVf/VgXhvK1f2Iw2JKkd2EzJgz7KbHAwnUanX8n4=";
+  };
+
+  dontUnpack = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm644 $src $out/share/fonts/truetype/AhomUnicode.ttf
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    homepage = "https://github.com/enabling-languages/tai-languages";
+    description = "Unicode-compliant Tai Ahom font";
+    maintainers = with maintainers; [ mathnerd314 ];
+    license = licenses.ofl; # See font metadata
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/data/fonts/ankacoder/condensed.nix b/pkgs/data/fonts/ankacoder/condensed.nix
deleted file mode 100644
index ebcd69d68ee0..000000000000
--- a/pkgs/data/fonts/ankacoder/condensed.nix
+++ /dev/null
@@ -1,33 +0,0 @@
-{
-  lib,
-  stdenvNoCC,
-  fetchzip,
-}:
-
-stdenvNoCC.mkDerivation rec {
-  pname = "ankacoder-condensed";
-  version = "1.100";
-
-  src = fetchzip {
-    url = "https://storage.googleapis.com/google-code-archive-downloads/v2/code.google.com/anka-coder-fonts/AnkaCoderCondensed.${version}.zip";
-    stripRoot = false;
-    hash = "sha256-NHrkV4Sb7i+DC4e4lToEYzah3pI+sKyYf2rGbhWj7iY=";
-  };
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/share/fonts/truetype
-    cp *.ttf $out/share/fonts/truetype
-
-    runHook postInstall
-  '';
-
-  meta = with lib; {
-    description = "Anka/Coder Condensed font";
-    homepage = "https://code.google.com/archive/p/anka-coder-fonts";
-    license = licenses.ofl;
-    maintainers = [ ];
-    platforms = platforms.all;
-  };
-}
diff --git a/pkgs/data/fonts/ankacoder/default.nix b/pkgs/data/fonts/ankacoder/default.nix
deleted file mode 100644
index f11a8dda67c5..000000000000
--- a/pkgs/data/fonts/ankacoder/default.nix
+++ /dev/null
@@ -1,33 +0,0 @@
-{
-  lib,
-  stdenvNoCC,
-  fetchzip,
-}:
-
-stdenvNoCC.mkDerivation rec {
-  pname = "ankacoder";
-  version = "1.100";
-
-  src = fetchzip {
-    url = "https://storage.googleapis.com/google-code-archive-downloads/v2/code.google.com/anka-coder-fonts/AnkaCoder.${version}.zip";
-    stripRoot = false;
-    hash = "sha256-14ItaSQ/fO/WDq0O4SXGWnZgiM0kayJrWQgsKb7bsyY=";
-  };
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/share/fonts/truetype
-    cp *.ttf $out/share/fonts/truetype
-
-    runHook postInstall
-  '';
-
-  meta = with lib; {
-    description = "Anka/Coder fonts";
-    homepage = "https://code.google.com/archive/p/anka-coder-fonts";
-    license = licenses.ofl;
-    maintainers = [ ];
-    platforms = platforms.all;
-  };
-}
diff --git a/pkgs/data/fonts/arphic/default.nix b/pkgs/data/fonts/arphic/default.nix
deleted file mode 100644
index e658dcb713ff..000000000000
--- a/pkgs/data/fonts/arphic/default.nix
+++ /dev/null
@@ -1,82 +0,0 @@
-{
-  lib,
-  stdenvNoCC,
-  fetchurl,
-  mkfontdir,
-  mkfontscale,
-}:
-
-let
-  version = "0.2.20080216.2";
-in
-{
-  arphic-ukai = stdenvNoCC.mkDerivation rec {
-    pname = "arphic-ukai";
-    inherit version;
-
-    src = fetchurl {
-      url = "mirror://ubuntu/pool/main/f/fonts-${pname}/fonts-${pname}_${version}.orig.tar.bz2";
-      hash = "sha256-tJaNc1GfT4dH6FVI+4XSG2Zdob8bqQCnxJmXbmqK49I=";
-    };
-
-    nativeBuildInputs = [
-      mkfontscale
-      mkfontdir
-    ];
-
-    installPhase = ''
-      runHook preInstall
-
-      install -D -v ukai.ttc $out/share/fonts/truetype/arphic-ukai.ttc
-      cd $out/share/fonts
-      mkfontdir
-      mkfontscale
-
-      runHook postInstall
-    '';
-
-    meta = with lib; {
-      description = "CJK Unicode font Kai style";
-      homepage = "https://www.freedesktop.org/wiki/Software/CJKUnifonts/";
-
-      license = licenses.arphicpl;
-      maintainers = [ maintainers.changlinli ];
-      platforms = platforms.all;
-    };
-  };
-
-  arphic-uming = stdenvNoCC.mkDerivation rec {
-    pname = "arphic-uming";
-    inherit version;
-
-    src = fetchurl {
-      url = "mirror://ubuntu/pool/main/f/fonts-${pname}/fonts-${pname}_${version}.orig.tar.bz2";
-      hash = "sha256-48GeBOp6VltKz/bx5CSAhNLhB1LjBb991sdugIYNwds=";
-    };
-
-    nativeBuildInputs = [
-      mkfontscale
-      mkfontdir
-    ];
-
-    installPhase = ''
-      runHook preInstall
-
-      install -D -v uming.ttc $out/share/fonts/truetype/arphic-uming.ttc
-      cd $out/share/fonts
-      mkfontdir
-      mkfontscale
-
-      runHook postInstall
-    '';
-
-    meta = with lib; {
-      description = "CJK Unicode font Ming style";
-      homepage = "https://www.freedesktop.org/wiki/Software/CJKUnifonts/";
-
-      license = licenses.arphicpl;
-      maintainers = [ maintainers.changlinli ];
-      platforms = platforms.all;
-    };
-  };
-}
diff --git a/pkgs/data/fonts/fira-code/default.nix b/pkgs/data/fonts/fira-code/default.nix
deleted file mode 100644
index 66ca9f0050a2..000000000000
--- a/pkgs/data/fonts/fira-code/default.nix
+++ /dev/null
@@ -1,41 +0,0 @@
-{
-  lib,
-  stdenvNoCC,
-  fetchzip,
-  useVariableFont ? true,
-}:
-
-stdenvNoCC.mkDerivation (finalAttrs: {
-  pname = "fira-code";
-  version = "6.2";
-
-  src = fetchzip {
-    url = "https://github.com/tonsky/FiraCode/releases/download/${finalAttrs.version}/Fira_Code_v${finalAttrs.version}.zip";
-    stripRoot = false;
-    hash = "sha256-UHOwZL9WpCHk6vZaqI/XfkZogKgycs5lWg1p0XdQt0A=";
-  };
-
-  # only extract the variable font because everything else is a duplicate
-  installPhase = ''
-    runHook preInstall
-
-    install -Dm644 -t $out/share/fonts/truetype ${
-      if useVariableFont then "variable_ttf/*-VF.ttf" else "ttf/*.ttf"
-    }
-
-    runHook postInstall
-  '';
-
-  meta = with lib; {
-    homepage = "https://github.com/tonsky/FiraCode";
-    description = "Monospace font with programming ligatures";
-    longDescription = ''
-      Fira Code is a monospace font extending the Fira Mono font with
-      a set of ligatures for common programming multi-character
-      combinations.
-    '';
-    license = licenses.ofl;
-    maintainers = [ maintainers.rycee ];
-    platforms = platforms.all;
-  };
-})
diff --git a/pkgs/data/fonts/fira-code/symbols.nix b/pkgs/data/fonts/fira-code/symbols.nix
deleted file mode 100644
index 09c9fc812590..000000000000
--- a/pkgs/data/fonts/fira-code/symbols.nix
+++ /dev/null
@@ -1,35 +0,0 @@
-{
-  lib,
-  stdenvNoCC,
-  fetchzip,
-}:
-
-stdenvNoCC.mkDerivation {
-  pname = "fira-code-symbols";
-  version = "20160811";
-
-  src = fetchzip {
-    url = "https://github.com/tonsky/FiraCode/files/412440/FiraCode-Regular-Symbol.zip";
-    hash = "sha256-7y51blEn0Osf8azytK08zJgtfVX/CIWQkiOoRzYKIa4=";
-  };
-
-  installPhase = ''
-    runHook preInstall
-
-    install -Dm644 *.otf -t $out/share/fonts/opentype
-
-    runHook postInstall
-  '';
-
-  meta = with lib; {
-    description = "FiraCode unicode ligature glyphs in private use area";
-    longDescription = ''
-      FiraCode uses ligatures, which some editors don’t support.
-      This addition adds them as glyphs to the private unicode use area.
-      See https://github.com/tonsky/FiraCode/issues/211.
-    '';
-    license = licenses.ofl;
-    maintainers = [ ];
-    homepage = "https://github.com/tonsky/FiraCode/issues/211#issuecomment-239058632";
-  };
-}
diff --git a/pkgs/data/fonts/hackgen/default.nix b/pkgs/data/fonts/hackgen/default.nix
deleted file mode 100644
index 9517dba23096..000000000000
--- a/pkgs/data/fonts/hackgen/default.nix
+++ /dev/null
@@ -1,31 +0,0 @@
-{
-  lib,
-  stdenvNoCC,
-  fetchzip,
-}:
-
-stdenvNoCC.mkDerivation (finalAttrs: {
-  pname = "hackgen-font";
-  version = "2.10.0";
-
-  src = fetchzip {
-    url = "https://github.com/yuru7/HackGen/releases/download/v${finalAttrs.version}/HackGen_v${finalAttrs.version}.zip";
-    hash = "sha256-cIFrYfjPLspXYfaiITmlIMes6dP9fwjJ59wD9FLO0OU=";
-  };
-
-  installPhase = ''
-    runHook preInstall
-
-    install -Dm644 *.ttf -t $out/share/fonts/hackgen
-
-    runHook postInstall
-  '';
-
-  meta = {
-    description = "Composite font of Hack and GenJyuu-Goghic";
-    homepage = "https://github.com/yuru7/HackGen";
-    license = lib.licenses.ofl;
-    platforms = lib.platforms.all;
-    maintainers = with lib.maintainers; [ natsukium ];
-  };
-})
diff --git a/pkgs/data/fonts/hackgen/nerdfont.nix b/pkgs/data/fonts/hackgen/nerdfont.nix
deleted file mode 100644
index ad5e207356c1..000000000000
--- a/pkgs/data/fonts/hackgen/nerdfont.nix
+++ /dev/null
@@ -1,31 +0,0 @@
-{
-  lib,
-  stdenvNoCC,
-  fetchzip,
-}:
-
-stdenvNoCC.mkDerivation (finalAttrs: {
-  pname = "hackgen-nf-font";
-  version = "2.10.0";
-
-  src = fetchzip {
-    url = "https://github.com/yuru7/HackGen/releases/download/v${finalAttrs.version}/HackGen_NF_v${finalAttrs.version}.zip";
-    hash = "sha256-n0ibIzNIy5tUdC0QEWRRW4S5Byih39agW2IxCiqTLoQ=";
-  };
-
-  installPhase = ''
-    runHook preInstall
-
-    install -Dm644 *.ttf -t $out/share/fonts/hackgen-nf
-
-    runHook postInstall
-  '';
-
-  meta = {
-    description = "Composite font of Hack, GenJyuu-Gothic and nerd-fonts";
-    homepage = "https://github.com/yuru7/HackGen";
-    license = lib.licenses.ofl;
-    platforms = lib.platforms.all;
-    maintainers = with lib.maintainers; [ natsukium ];
-  };
-})
diff --git a/pkgs/data/fonts/inconsolata/default.nix b/pkgs/data/fonts/inconsolata/default.nix
deleted file mode 100644
index a2493ed2d227..000000000000
--- a/pkgs/data/fonts/inconsolata/default.nix
+++ /dev/null
@@ -1,33 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-}:
-
-stdenv.mkDerivation {
-  pname = "inconsolata";
-  version = "3.001";
-
-  src = fetchFromGitHub {
-    owner = "google";
-    repo = "fonts";
-    rev = "0f203e3740b5eb77e0b179dff1e5869482676782";
-    sha256 = "sha256-Q8eUJ0mkoB245Ifz5ulxx61x4+AqKhG0uqhWF2nSLpw=";
-  };
-
-  installPhase = ''
-    install -m644 --target $out/share/fonts/truetype/inconsolata -D $src/ofl/inconsolata/static/*.ttf
-  '';
-
-  meta = with lib; {
-    homepage = "https://www.levien.com/type/myfonts/inconsolata.html";
-    description = "Monospace font for both screen and print";
-    maintainers = with maintainers; [
-      appsforartists
-      mikoim
-      raskin
-    ];
-    license = licenses.ofl;
-    platforms = platforms.all;
-  };
-}
diff --git a/pkgs/data/fonts/inconsolata/lgc.nix b/pkgs/data/fonts/inconsolata/lgc.nix
deleted file mode 100644
index a32b0247cefd..000000000000
--- a/pkgs/data/fonts/inconsolata/lgc.nix
+++ /dev/null
@@ -1,60 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  fontforge,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "inconsolata-lgc";
-  version = "1.3";
-
-  src = fetchFromGitHub {
-    owner = "MihailJP";
-    repo = "Inconsolata-LGC";
-    rev = "8adfef7a7316fcd2e9a5857054c7cdb2babeb35d";
-    sha256 = "0dqjj3mlc28s8ljnph6l086b4j9r5dly4fldq59crycwys72zzai";
-  };
-
-  nativeBuildInputs = [ fontforge ];
-
-  installPhase = ''
-    find . -name '*.ttf' -exec install -m444 -Dt $out/share/fonts/truetype {} \;
-    find . -name '*.otf' -exec install -m444 -Dt $out/share/fonts/opentype {} \;
-    install -m444 -Dt $out/share/doc/${pname}-${version} LICENSE README
-  '';
-
-  meta = with lib; {
-    description = "Fork of Inconsolata font, with proper support of Cyrillic and Greek";
-    longDescription = ''
-      Inconsolata is one of the most suitable font for programmers created by Raph
-      Levien. Since the original Inconsolata does not contain Cyrillic alphabet,
-      it was slightly inconvenient for not a few programmers from Russia.
-
-      Inconsolata LGC is a modified version of Inconsolata with added the Cyrillic
-      alphabet which directly descends from Inconsolata Hellenic supporting modern
-      Greek.
-
-      Inconsolata LGC is licensed under SIL OFL.
-
-
-      Inconsolata LGC changes:
-      * Cyrillic glyphs added.
-      * Italic and Bold font added.
-
-      Changes inherited from Inconsolata Hellenic:
-      * Greek glyphs.
-
-      Changes inherited from Inconsolata-dz:
-      * Straight quotation marks.
-    '';
-
-    # See `License.txt' for details.
-    license = licenses.ofl;
-    homepage = "https://github.com/MihailJP/Inconsolata-LGC";
-    maintainers = with maintainers; [
-      avnik
-      rht
-    ];
-  };
-}
diff --git a/pkgs/data/fonts/input-fonts/default.nix b/pkgs/data/fonts/input-fonts/default.nix
deleted file mode 100644
index 93d329782967..000000000000
--- a/pkgs/data/fonts/input-fonts/default.nix
+++ /dev/null
@@ -1,114 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchzip,
-  python3,
-  config,
-  acceptLicense ? config.input-fonts.acceptLicense or false,
-  parallel,
-  writeShellApplication,
-}:
-
-let
-
-  throwLicense = throw ''
-    Input is available free of charge for private/unpublished usage. This includes things like your personal coding app or for composing plain text documents.
-    To use it, you need to agree to its license: https://input.djr.com/license/
-
-    You can express acceptance by setting acceptLicense to true in your
-    configuration. Note that this is not a free license so it requires allowing
-    unfree licenses.
-
-    configuration.nix:
-      nixpkgs.config.allowUnfree = true;
-      nixpkgs.config.input-fonts.acceptLicense = true;
-
-    config.nix:
-      allowUnfree = true;
-      input-fonts.acceptLicense = true;
-
-    If you would like to support this project, consider purchasing a license at <http://input.djr.com/buy>.
-  '';
-
-  releaseDate = "2015-06-24";
-
-in
-
-stdenv.mkDerivation rec {
-  pname = "input-fonts";
-  version = "1.2";
-
-  src =
-    assert !acceptLicense -> throwLicense;
-    fetchzip {
-      name = "input-fonts-${version}";
-      # Add .zip parameter so that zip unpackCmd can match it.
-      url = "https://input.djr.com/build/?fontSelection=whole&a=0&g=0&i=0&l=0&zero=0&asterisk=0&braces=0&preset=default&line-height=1.2&accept=I+do&email=&.zip";
-      sha256 = "BESZ4Bjgm2hvQ7oPpMvYSlE8EqvQjqHZtXWIovqyIzA=";
-      stripRoot = false;
-
-      # Reset the timestamp to release date for determinism.
-      postFetch =
-        let
-          ttf-fixup = writeShellApplication {
-            name = "ttf-fixup";
-            runtimeInputs = [ python3.pkgs.fonttools ];
-            text = ''
-              if [ $# != 1 ]; then
-                echo "Usage: $0 <file.ttf>: Resets timestamp on <file.ttf> for determinism" >&2
-                exit 1
-              fi
-
-              ttf_file="$1"
-              ttx_file=$(dirname "$ttf_file")/$(basename "$ttf_file" .ttf).ttx
-              ttx "$ttf_file"
-              rm "$ttf_file"
-              touch -m -t ${builtins.replaceStrings [ "-" ] [ "" ] releaseDate}0000 "$ttx_file"
-              ttx --recalc-timestamp "$ttx_file"
-              rm "$ttx_file"
-            '';
-          };
-        in
-        ''
-          find $out/Input_Fonts -type f -name '*.ttf' -print0 | ${lib.getExe parallel} -0 -j $NIX_BUILD_CORES ${lib.getExe ttf-fixup} {}
-        '';
-    };
-
-  dontConfigure = true;
-  dontBuild = true;
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/share/fonts/truetype
-    find Input_Fonts -name "*.ttf" -exec cp -a {} "$out"/share/fonts/truetype/ \;
-    mkdir -p "$out"/share/doc
-    cp -a *.txt "$out"/share/doc/
-
-    runHook postInstall
-  '';
-
-  meta = with lib; {
-    description = "Fonts for Code, from Font Bureau";
-    longDescription = ''
-      Input is a font family designed for computer programming, data,
-      and text composition. It was designed by David Jonathan Ross
-      between 2012 and 2014 and published by The Font Bureau. It
-      contains a wide array of styles so you can fine-tune the
-      typography that works best in your editing environment.
-
-      Input Mono is a monospaced typeface, where all characters occupy
-      a fixed width. Input Sans and Serif are proportional typefaces
-      that are designed with all of the features of a good monospace —
-      generous spacing, large punctuation, and easily distinguishable
-      characters — but without the limitations of a fixed width.
-    '';
-    homepage = "https://input.djr.com/";
-    license = licenses.unfree;
-    maintainers = with maintainers; [
-      jtojnar
-      romildo
-    ];
-    platforms = platforms.all;
-  };
-}
diff --git a/pkgs/data/fonts/joypixels/default.nix b/pkgs/data/fonts/joypixels/default.nix
deleted file mode 100644
index a10092eecd57..000000000000
--- a/pkgs/data/fonts/joypixels/default.nix
+++ /dev/null
@@ -1,127 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  config,
-  acceptLicense ? config.joypixels.acceptLicense or false,
-}:
-
-let
-  inherit (stdenv.hostPlatform.parsed) kernel;
-
-  systemSpecific =
-    {
-      darwin = rec {
-        systemTag = "nix-darwin";
-        capitalized = systemTag;
-        fontFile = "JoyPixels-SBIX.ttf";
-      };
-    }
-    .${kernel.name} or rec {
-      systemTag = "nixos";
-      capitalized = "NixOS";
-      fontFile = "joypixels-android.ttf";
-    };
-
-  joypixels-free-license = with systemSpecific; {
-    spdxId = "LicenseRef-JoyPixels-Free";
-    fullName = "JoyPixels Free License Agreement";
-    url = "https://cdn.joypixels.com/free-license.pdf";
-    free = false;
-  };
-
-  joypixels-license-appendix = with systemSpecific; {
-    spdxId = "LicenseRef-JoyPixels-NixOS-Appendix";
-    fullName = "JoyPixels ${capitalized} License Appendix";
-    url = "https://cdn.joypixels.com/distributions/${systemTag}/appendix/joypixels-license-appendix.pdf";
-    free = false;
-  };
-
-  throwLicense = throw ''
-    Use of the JoyPixels font requires acceptance of the license.
-      - ${joypixels-free-license.fullName} [1]
-      - ${joypixels-license-appendix.fullName} [2]
-
-    You can express acceptance by setting acceptLicense to true in your
-    configuration. Note that this is not a free license so it requires allowing
-    unfree licenses.
-
-    configuration.nix:
-      nixpkgs.config.allowUnfreePredicate = pkg:
-        builtins.elem (lib.getName pkg) [
-          "joypixels"
-        ];
-      nixpkgs.config.joypixels.acceptLicense = true;
-
-    config.nix:
-      allowUnfreePredicate = pkg: builtins.elem (lib.getName pkg) [
-        "joypixels"
-      ];
-      joypixels.acceptLicense = true;
-
-    [1]: ${joypixels-free-license.url}
-    [2]: ${joypixels-license-appendix.url}
-  '';
-
-in
-
-stdenv.mkDerivation rec {
-  pname = "joypixels";
-  version = "9.0.0";
-
-  src =
-    assert !acceptLicense -> throwLicense;
-    with systemSpecific;
-    fetchurl {
-      name = fontFile;
-      url = "https://cdn.joypixels.com/distributions/${systemTag}/font/${version}/${fontFile}";
-      sha256 =
-        {
-          darwin = "sha256-muUxXzz8BePyPsiZocYvM0ebM1H+u84ysN5YUvsMLiU=";
-        }
-        .${kernel.name} or "sha256-pmGsVgYSK/c5OlhOXhNlRBs/XppMXmsHcZeSmIkuED4=";
-    };
-
-  dontUnpack = true;
-
-  installPhase = with systemSpecific; ''
-    runHook preInstall
-
-    install -Dm644 $src $out/share/fonts/truetype/${fontFile}
-
-    runHook postInstall
-  '';
-
-  meta = with lib; {
-    description = "Finest emoji you can use legally (formerly EmojiOne)";
-    longDescription = ''
-      Updated for 2024! JoyPixels 9.0 includes 3,820 originally crafted icon
-      designs and is 100% Unicode 15.1 compatible. We offer the largest
-      selection of files ranging from png, svg, iconjar, and fonts (sprites
-      available upon request).
-    '';
-    homepage = "https://www.joypixels.com/fonts";
-    hydraPlatforms = [ ]; # Just a binary file download, nothing to cache.
-    license =
-      let
-        free-license = joypixels-free-license;
-        appendix = joypixels-license-appendix;
-      in
-      with systemSpecific;
-      {
-        spdxId = "LicenseRef-JoyPixels-Free-with-${capitalized}-Appendix";
-        fullName = "${free-license.fullName} with ${appendix.fullName}";
-        url = free-license.url;
-        appendixUrl = appendix.url;
-        free = false;
-        redistributable = true;
-      };
-    maintainers = with maintainers; [
-      toonn
-      jtojnar
-    ];
-    # Not quite accurate since it's a font, not a program, but clearly
-    # indicates we're not actually building it from source.
-    sourceProvenance = [ sourceTypes.binaryNativeCode ];
-  };
-}
diff --git a/pkgs/data/fonts/navilu/default.nix b/pkgs/data/fonts/navilu/default.nix
deleted file mode 100644
index e796bebd3bf1..000000000000
--- a/pkgs/data/fonts/navilu/default.nix
+++ /dev/null
@@ -1,36 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  fontforge,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "navilu-font";
-  version = "1.2";
-
-  src = fetchFromGitHub {
-    owner = "aravindavk";
-    repo = "Navilu";
-    rev = "v${version}";
-    sha256 = "1vm6n04siaa0zf6jzp5s2gzgr2qxs3vdnmcmg4dcy07py2kd2fla";
-  };
-
-  nativeBuildInputs = [ fontforge ];
-
-  dontConfigure = true;
-
-  preBuild = "patchShebangs generate.pe";
-
-  installPhase = "install -Dm444 -t $out/share/fonts/truetype/ Navilu.ttf";
-
-  meta =
-    with lib;
-    src.meta
-    // {
-      description = "Kannada handwriting font";
-      license = licenses.gpl3Plus;
-      platforms = platforms.all;
-      maintainers = with maintainers; [ ehmry ];
-    };
-}
diff --git a/pkgs/data/fonts/paratype-pt/mono.nix b/pkgs/data/fonts/paratype-pt/mono.nix
deleted file mode 100644
index f42b680b174f..000000000000
--- a/pkgs/data/fonts/paratype-pt/mono.nix
+++ /dev/null
@@ -1,41 +0,0 @@
-{
-  lib,
-  stdenvNoCC,
-  fetchzip,
-}:
-
-stdenvNoCC.mkDerivation rec {
-  pname = "paratype-pt-mono";
-  version = "2.005";
-
-  src = fetchzip {
-    urls = [
-      "https://company.paratype.com/system/attachments/631/original/ptmono.zip"
-      "http://rus.paratype.ru/system/attachments/631/original/ptmono.zip"
-    ];
-    stripRoot = false;
-    hash = "sha256-mfDAu/KGelC6wZpUCrUrLVZKo+XiKNBqcpMI8tH2tMw=";
-  };
-
-  installPhase = ''
-    runHook preInstall
-
-    install -Dm644 *.ttf -t $out/share/fonts/truetype
-    install -Dm644 *.txt -t $out/share/doc/paratype
-
-    runHook postInstall
-  '';
-
-  meta = with lib; {
-    homepage = "http://www.paratype.ru/public/";
-    description = "Open Paratype font";
-
-    license = "Open Paratype license";
-    # no commercial distribution of the font on its own
-    # must rename on modification
-    # http://www.paratype.ru/public/pt_openlicense.asp
-
-    platforms = platforms.all;
-    maintainers = with maintainers; [ raskin ];
-  };
-}
diff --git a/pkgs/data/fonts/paratype-pt/sans.nix b/pkgs/data/fonts/paratype-pt/sans.nix
deleted file mode 100644
index ee5dbaa08811..000000000000
--- a/pkgs/data/fonts/paratype-pt/sans.nix
+++ /dev/null
@@ -1,41 +0,0 @@
-{
-  lib,
-  stdenvNoCC,
-  fetchzip,
-}:
-
-stdenvNoCC.mkDerivation rec {
-  pname = "paratype-pt-sans";
-  version = "2.005";
-
-  src = fetchzip {
-    urls = [
-      "https://company.paratype.com/system/attachments/629/original/ptsans.zip"
-      "http://rus.paratype.ru/system/attachments/629/original/ptsans.zip"
-    ];
-    stripRoot = false;
-    hash = "sha256-34TqYXtWzkAstaGQBhJy+/hVk5tg6ZvHZ/kvUroWVLs=";
-  };
-
-  installPhase = ''
-    runHook preInstall
-
-    install -Dm644 *.ttf -t $out/share/fonts/truetype
-    install -Dm644 *.txt -t $out/share/doc/paratype
-
-    runHook postInstall
-  '';
-
-  meta = with lib; {
-    homepage = "http://www.paratype.ru/public/";
-    description = "Open Paratype font";
-
-    license = "Open Paratype license";
-    # no commercial distribution of the font on its own
-    # must rename on modification
-    # http://www.paratype.ru/public/pt_openlicense.asp
-
-    platforms = platforms.all;
-    maintainers = with maintainers; [ raskin ];
-  };
-}
diff --git a/pkgs/data/fonts/paratype-pt/serif.nix b/pkgs/data/fonts/paratype-pt/serif.nix
deleted file mode 100644
index cd825742c71c..000000000000
--- a/pkgs/data/fonts/paratype-pt/serif.nix
+++ /dev/null
@@ -1,41 +0,0 @@
-{
-  lib,
-  stdenvNoCC,
-  fetchzip,
-}:
-
-stdenvNoCC.mkDerivation rec {
-  pname = "paratype-pt-serif";
-  version = "2.005";
-
-  src = fetchzip {
-    urls = [
-      "https://company.paratype.com/system/attachments/634/original/ptserif.zip"
-      "http://rus.paratype.ru/system/attachments/634/original/ptserif.zip"
-    ];
-    stripRoot = false;
-    hash = "sha256-4L3t5NEHmj975fn8eBAkRUO1OL0xseNp9g7k7tt/O2c=";
-  };
-
-  installPhase = ''
-    runHook preInstall
-
-    install -Dm644 *.ttf -t $out/share/fonts/truetype
-    install -Dm644 *.txt -t $out/share/doc/paratype
-
-    runHook postInstall
-  '';
-
-  meta = with lib; {
-    homepage = "http://www.paratype.ru/public/";
-    description = "Open Paratype font";
-
-    license = "Open Paratype license";
-    # no commercial distribution of the font on its own
-    # must rename on modification
-    # http://www.paratype.ru/public/pt_openlicense.asp
-
-    platforms = platforms.all;
-    maintainers = with maintainers; [ raskin ];
-  };
-}
diff --git a/pkgs/data/fonts/profont/default.nix b/pkgs/data/fonts/profont/default.nix
deleted file mode 100644
index ed264c41f247..000000000000
--- a/pkgs/data/fonts/profont/default.nix
+++ /dev/null
@@ -1,52 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchzip,
-  xorg,
-}:
-
-stdenv.mkDerivation {
-  pname = "profont";
-  version = "2019-11";
-
-  # Note: stripRoot doesn't work because the archive
-  # contains the metadata directory `__MACOSX`.
-  src =
-    fetchzip {
-      url = "https://tobiasjung.name/downloadfile.php?file=profont-x11.zip";
-      sha256 = "12dbm87wvcpmn7nzgzwlk45cybp091diara8blqm6129ps27z6kb";
-      stripRoot = false;
-    }
-    + /profont-x11;
-
-  srcOtb =
-    fetchzip {
-      url = "https://tobiasjung.name/downloadfile.php?file=profont-otb.zip";
-      sha256 = "18rfhfqrsj3510by0w1a7ak5as6r2cxh8xv02xc1y30mfa6g24x6";
-      stripRoot = false;
-    }
-    + /profont-otb;
-
-  dontBuild = true;
-
-  nativeBuildInputs = [ xorg.mkfontscale ];
-
-  installPhase = ''
-    mkdir -p "$out/share/fonts/misc"
-    for f in *.pcf; do
-      gzip -n -9 -c "$f" > "$out/share/fonts/misc/$f.gz"
-    done
-    install -D -m 644 LICENSE -t "$out/share/doc/$pname"
-    install -D -m 644 "$srcOtb/profontn.otb" -t $out/share/fonts/misc
-    mkfontdir "$out/share/fonts/misc"
-  '';
-
-  meta = with lib; {
-    homepage = "https://tobiasjung.name/profont/";
-    description = "Monospaced font created to be a most readable font for programming";
-    maintainers = with maintainers; [ myrl ];
-    license = licenses.mit;
-    platforms = platforms.all;
-  };
-
-}
diff --git a/pkgs/data/fonts/tai-languages/default.nix b/pkgs/data/fonts/tai-languages/default.nix
deleted file mode 100644
index 97acb4920610..000000000000
--- a/pkgs/data/fonts/tai-languages/default.nix
+++ /dev/null
@@ -1,38 +0,0 @@
-{
-  lib,
-  stdenvNoCC,
-  fetchurl,
-}:
-
-{
-  tai-ahom = stdenvNoCC.mkDerivation rec {
-    pname = "tai-ahom";
-    version = "unstable-2015-07-06";
-
-    src = fetchurl {
-      url = "https://github.com/enabling-languages/tai-languages/raw/b57a3ea4589af69bb8e87c6c4bb7cd367b52f0b7/ahom/.fonts/ttf/.original/AhomUnicode_FromMartin.ttf";
-      hash = "sha256-U1vcVf/VgXhvK1f2Iw2JKkd2EzJgz7KbHAwnUanX8n4=";
-    };
-
-    dontUnpack = true;
-
-    installPhase = ''
-      runHook preInstall
-
-      install -Dm644 $src $out/share/fonts/truetype/AhomUnicode.ttf
-
-      runHook postInstall
-    '';
-
-    meta = with lib; {
-      homepage = "https://github.com/enabling-languages/tai-languages";
-      description = "Unicode-compliant Tai Ahom font";
-      maintainers = with maintainers; [ mathnerd314 ];
-      license = licenses.ofl; # See font metadata
-      platforms = platforms.all;
-    };
-  };
-
-  # TODO: package others (Khamti Shan, Tai Aiton, Tai Phake, and/or Assam Tai)
-
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 58f4ab07d90a..8cae33627c19 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1645,9 +1645,6 @@ with pkgs;
 
   arpack-mpi = arpack.override { useMpi = true; };
 
-  inherit (callPackages ../data/fonts/arphic {})
-    arphic-ukai arphic-uming;
-
   asymptote = libsForQt5.callPackage ../tools/graphics/asymptote { };
 
   atomicparsley = callPackage ../tools/video/atomicparsley {
@@ -4380,8 +4377,6 @@ with pkgs;
 
   mytetra = libsForQt5.callPackage ../applications/office/mytetra { };
 
-  navilu-font = callPackage ../data/fonts/navilu { stdenv = stdenvNoCC; };
-
   nerd-fonts = recurseIntoAttrs (callPackage ../data/fonts/nerd-fonts { });
 
   netcdf-mpi = netcdf.override {
@@ -12711,9 +12706,6 @@ with pkgs;
 
   andromeda-gtk-theme = libsForQt5.callPackage ../data/themes/andromeda-gtk-theme { };
 
-  ankacoder = callPackage ../data/fonts/ankacoder { };
-  ankacoder-condensed = callPackage ../data/fonts/ankacoder/condensed.nix { };
-
   ant-theme = callPackage ../data/themes/ant-theme/ant.nix { };
 
   ant-bloody-theme = callPackage ../data/themes/ant-theme/ant-bloody.nix { };
@@ -12772,9 +12764,6 @@ with pkgs;
     inherit (nodePackages) svgo;
   };
 
-  fira-code = callPackage ../data/fonts/fira-code { };
-  fira-code-symbols = callPackage ../data/fonts/fira-code/symbols.nix { };
-
   flat-remix-icon-theme = callPackage ../data/icons/flat-remix-icon-theme {
     inherit (plasma5Packages) breeze-icons;
   };
@@ -12816,22 +12805,10 @@ with pkgs;
     inherit (plasma5Packages) breeze-icons;
   };
 
-  hackgen-font = callPackage ../data/fonts/hackgen { };
-
-  hackgen-nf-font = callPackage ../data/fonts/hackgen/nerdfont.nix { };
-
-  inconsolata = callPackage ../data/fonts/inconsolata { };
-
-  inconsolata-lgc = callPackage ../data/fonts/inconsolata/lgc.nix { };
-
-  input-fonts = callPackage ../data/fonts/input-fonts { };
-
   iosevka = callPackage ../data/fonts/iosevka { };
   iosevka-bin = callPackage ../data/fonts/iosevka/bin.nix { };
   iosevka-comfy = recurseIntoAttrs (callPackages ../data/fonts/iosevka/comfy.nix {});
 
-  joypixels = callPackage ../data/fonts/joypixels { };
-
   kde-rounded-corners = kdePackages.callPackage ../data/themes/kwin-decorations/kde-rounded-corners { };
 
   kora-icon-theme = callPackage ../data/icons/kora-icon-theme {
@@ -12917,10 +12894,6 @@ with pkgs;
 
   papis = with python3Packages; toPythonApplication papis;
 
-  paratype-pt-mono = callPackage ../data/fonts/paratype-pt/mono.nix { };
-  paratype-pt-sans = callPackage ../data/fonts/paratype-pt/sans.nix { };
-  paratype-pt-serif = callPackage ../data/fonts/paratype-pt/serif.nix { };
-
   plata-theme = callPackage ../data/themes/plata {
     inherit (mate) marco;
   };
@@ -12931,8 +12904,6 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) Security;
   };
 
-  profont = callPackage ../data/fonts/profont { };
-
   qogir-kde = libsForQt5.callPackage ../data/themes/qogir-kde { };
 
   ricochet-refresh = callPackage ../by-name/ri/ricochet-refresh/package.nix {
@@ -12973,8 +12944,6 @@ with pkgs;
   source-han-serif-vf-otf = sourceHanPackages.serif-vf-otf;
   source-han-serif-vf-ttf = sourceHanPackages.serif-vf-ttf;
 
-  inherit (callPackages ../data/fonts/tai-languages { }) tai-ahom;
-
   tango-icon-theme = callPackage ../data/icons/tango-icon-theme {
     gtk = res.gtk2;
   };
