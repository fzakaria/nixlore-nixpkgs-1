From: "L0L1P0P1" <behradbadeli@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.manimgl: init at 1.7.2
Date: Fri, 14 Mar 2025 11:33:40 +0000
Message-ID: <389779.patch.62eb900676cd@nixpkgs.nixlore.dev>
In-Reply-To: <389779@nixpkgs.nixlore.dev>
References: <389779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389779/commits/62eb900676cdcaaeb0068c34a5abd4c4d6449d1c
X-GitHub-Login: L0L1P0P1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/manimgl/default.nix        | 246 ++++++++++++++++++
 pkgs/top-level/python-packages.nix            |   2 +
 2 files changed, 248 insertions(+)
 create mode 100644 pkgs/development/python-modules/manimgl/default.nix

diff --git a/pkgs/development/python-modules/manimgl/default.nix b/pkgs/development/python-modules/manimgl/default.nix
new file mode 100644
index 000000000000..5eb569e2452d
--- /dev/null
+++ b/pkgs/development/python-modules/manimgl/default.nix
@@ -0,0 +1,246 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  texliveInfraOnly,
+
+  # build-system
+  setuptools,
+
+  # dependencies
+  addict,
+  appdirs,
+  colour,
+  diskcache,
+  fonttools,
+  ipython,
+  isosurfaces,
+  manimpango,
+  mapbox-earcut,
+  matplotlib,
+  moderngl,
+  moderngl-window,
+  numpy,
+  pillow,
+  pydub,
+  pygments,
+  pyopengl,
+  pyperclip,
+  pyyaml,
+  rich,
+  scipy,
+  screeninfo,
+  skia-pathops,
+  svgelements,
+  sympy,
+  tqdm,
+  typing-extensions,
+  validators,
+
+  # tests
+  ffmpeg,
+}:
+
+let
+  # This is a list of all LaTeX packages used by manimgl according to manimlib/tex_templates.yml
+  manim-tinytex = texliveInfraOnly.withPackages (
+    ps: with ps; [
+
+      # tinytex
+      amsfonts
+      amsmath
+      atbegshi
+      atveryend
+      auxhook
+      babel
+      bibtex
+      bigintcalc
+      bitset
+      booktabs
+      cm
+      dehyph
+      dvipdfmx
+      dvips
+      ec
+      epstopdf-pkg
+      etex
+      etexcmds
+      etoolbox
+      euenc
+      everyshi
+      fancyvrb
+      filehook
+      firstaid
+      float
+      fontspec
+      framed
+      geometry
+      gettitlestring
+      glyphlist
+      graphics
+      graphics-cfg
+      graphics-def
+      grffile
+      helvetic
+      hycolor
+      hyperref
+      hyph-utf8
+      iftex
+      inconsolata
+      infwarerr
+      intcalc
+      knuth-lib
+      kvdefinekeys
+      kvoptions
+      kvsetkeys
+      l3backend
+      l3kernel
+      l3packages
+      latex
+      latex-amsmath-dev
+      latex-bin
+      latex-fonts
+      latex-tools-dev
+      latexconfig
+      latexmk
+      letltxmacro
+      lm
+      lm-math
+      ltxcmds
+      lua-alt-getopt
+      luahbtex
+      lualatex-math
+      lualibs
+      luaotfload
+      luatex
+      mdwtools
+      metafont
+      mfware
+      natbib
+      pdfescape
+      pdftex
+      pdftexcmds
+      plain
+      psnfss
+      refcount
+      rerunfilecheck
+      stringenc
+      tex
+      tex-ini-files
+      times
+      tipa
+      tools
+      unicode-data
+      unicode-math
+      uniquecounter
+      url
+      xcolor
+      xetex
+      xetexconfig
+      xkeyval
+      xunicode
+      zapfding
+
+      # manim-latex
+      standalone
+      everysel
+      preview
+      doublestroke
+      setspace
+      rsfs
+      relsize
+      ragged2e
+      fundus-calligra
+      microtype
+      wasysym
+      physics
+      dvisvgm
+      jknapltx
+      wasy
+      cm-super
+      babel-english
+      gnu-freefont
+      mathastext
+      cbfonts-fd
+    ]
+  );
+in
+buildPythonPackage {
+  pname = "manimgl";
+  pyproject = true;
+  version = "1.7.2";
+
+  # Using hash rev because the tarball for the tag v1.7.2 gives the source to 1.7.1
+  src = fetchFromGitHub {
+    owner = "3b1b";
+    repo = "manim";
+    rev = "0c69ab6a32d4193f03ba9a604278eb3ce9699518";
+    hash = "sha256-mh55R0uTuPz86+dJNlHcgJP1KWXoBYi2p8NUCnu4gEo=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    addict
+    appdirs
+    colour
+    diskcache
+    fonttools
+    ipython
+    isosurfaces
+    manimpango
+    mapbox-earcut
+    matplotlib
+    moderngl
+    moderngl-window
+    numpy
+    pillow
+    pydub
+    pygments
+    pyopengl
+    pyperclip
+    pyyaml
+    rich
+    setuptools
+    scipy
+    screeninfo
+    skia-pathops
+    svgelements
+    sympy
+    tqdm
+    typing-extensions
+    validators
+  ];
+
+  makeWrapperArgs = [
+    "--prefix"
+    "PATH"
+    ":"
+    (lib.makeBinPath [
+      ffmpeg
+      manim-tinytex
+    ])
+  ];
+
+  doCheck = false;
+
+  meta = {
+    description = "Animation engine for explanatory math videos";
+    longDescription = ''
+      Manim is an engine for precise programmatic animations, designed for creating
+      explanatory math videos, as seen in the videos of 3Blue1Brown on Youtube.
+      This is the original version that is maintained by Grant Sanderson which is
+      based on OpenGL.
+    '';
+    changelog = "https://3b1b.github.io/manim/development/changelog.html";
+    homepage = "https://github.com/3b1b/manim";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      L0L1P0P
+      osbm
+    ];
+    mainProgram = "manimgl";
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 62ba4e93a29f..a16b8179be14 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8420,6 +8420,8 @@ self: super: with self; {
 
   manim-slides = callPackage ../development/python-modules/manim-slides { };
 
+  manimgl = callPackage ../development/python-modules/manimgl { };
+
   manimpango = callPackage ../development/python-modules/manimpango {
     inherit (pkgs.darwin.apple_sdk.frameworks) AppKit;
   };
