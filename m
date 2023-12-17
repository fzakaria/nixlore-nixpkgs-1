From: "Anna Aurora" <anna@annaaurora.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] psychopy: init at 2023.2.4
Date: Sun, 17 Dec 2023 01:02:11 +0000
Message-ID: <274862.patch.093b655f4c8a@nixpkgs.nixlore.dev>
In-Reply-To: <274862@nixpkgs.nixlore.dev>
References: <274862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274862/commits/093b655f4c8abe10dab5bf0030bb646bb09ec625
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/dukpy/default.nix          |  22 +++
 .../python-modules/ffpyplayer/default.nix     |  38 +++++
 .../python-modules/javascripthon/default.nix  |  28 ++++
 .../python-modules/psychopy/default.nix       | 137 ++++++++++++++++++
 .../python-modules/psychtoolbox/default.nix   |  53 +++++++
 .../python-modules/pyparallel/default.nix     |  21 +++
 pkgs/top-level/all-packages.nix               |   2 +
 pkgs/top-level/python-packages.nix            |  12 ++
 8 files changed, 313 insertions(+)
 create mode 100644 pkgs/development/python-modules/dukpy/default.nix
 create mode 100644 pkgs/development/python-modules/ffpyplayer/default.nix
 create mode 100644 pkgs/development/python-modules/javascripthon/default.nix
 create mode 100644 pkgs/development/python-modules/psychopy/default.nix
 create mode 100644 pkgs/development/python-modules/psychtoolbox/default.nix
 create mode 100644 pkgs/development/python-modules/pyparallel/default.nix

diff --git a/pkgs/development/python-modules/dukpy/default.nix b/pkgs/development/python-modules/dukpy/default.nix
new file mode 100644
index 000000000000..90ca6e9626b0
--- /dev/null
+++ b/pkgs/development/python-modules/dukpy/default.nix
@@ -0,0 +1,22 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+}:
+
+buildPythonPackage rec {
+  pname = "dukpy";
+  version = "0.3.0";
+  format = "setuptools";
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-yldy6Tc/PPd3KnEeZdt2XENh3PbU5lxdiMuHnp7j9aY=";
+  };
+  doCheck = false;
+
+  meta = with lib; {
+    homepage = "https://github.com/amol-/dukpy";
+    description = "Simple JavaScript interpreter for Python";
+    license = with licenses; [ mit ];
+    maintainers = with maintainers; [ annaaurora ];
+  };
+}
diff --git a/pkgs/development/python-modules/ffpyplayer/default.nix b/pkgs/development/python-modules/ffpyplayer/default.nix
new file mode 100644
index 000000000000..c7c5710f56fb
--- /dev/null
+++ b/pkgs/development/python-modules/ffpyplayer/default.nix
@@ -0,0 +1,38 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, pkg-config
+, SDL2
+, ffmpeg-full
+, cython
+, pytest
+}:
+
+buildPythonPackage rec {
+  pname = "ffpyplayer";
+  version = "4.5.1";
+  format = "setuptools";
+  src = fetchFromGitHub {
+    owner = "matham";
+    repo = pname;
+    rev = "refs/tags/v${version}";
+    hash = "sha256-hVZBcM03EqO93FtaQQIkwj6EgD9cQy51EdEnR6mpd6A=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+    cython
+    pytest
+  ];
+  buildInputs = [
+    SDL2
+    ffmpeg-full
+  ];
+
+  meta = with lib; {
+    homepage = "https://matham.github.io/ffpyplayer";
+    description = "A cython implementation of an ffmpeg based player";
+    license = with licenses; [ lgpl3Plus ];
+    maintainers = with maintainers; [ annaaurora ];
+  };
+}
diff --git a/pkgs/development/python-modules/javascripthon/default.nix b/pkgs/development/python-modules/javascripthon/default.nix
new file mode 100644
index 000000000000..77f43f81ed82
--- /dev/null
+++ b/pkgs/development/python-modules/javascripthon/default.nix
@@ -0,0 +1,28 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, dukpy
+, setuptools
+}:
+
+buildPythonPackage rec {
+  pname = "javascripthon";
+  version = "0.12";
+  format = "wheel";
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-7AC6cZkQQwaeQ2riALWKDiUy+6MPpFbWtLUf9/xbeX0=";
+  };
+
+  propagatedBuildInputs = [
+    dukpy
+    setuptools
+  ];
+
+  meta = with lib; {
+    homepage = "https://github.com/metapensiero/metapensiero.pj";
+    description = "A Python 3 to ES6 Javascript translator";
+    license = with licenses; [ mit gpl3Plus ];
+    maintainers = with maintainers; [ annaaurora ];
+  };
+}
diff --git a/pkgs/development/python-modules/psychopy/default.nix b/pkgs/development/python-modules/psychopy/default.nix
new file mode 100644
index 000000000000..3d2ffa31bf15
--- /dev/null
+++ b/pkgs/development/python-modules/psychopy/default.nix
@@ -0,0 +1,137 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, pdm-backend
+, distro
+, tomlkit
+, setuptools
+, six
+, packaging
+, numpy
+, scipy
+, matplotlib
+, pyglet
+, pillow
+, pyqt6
+, pandas
+#, questplus
+, openpyxl
+, xmlschema
+, soundfile
+, imageio
+, imageio-ffmpeg
+, psychtoolbox
+, gevent
+, psutil
+, pyzmq
+, ujson
+, msgpack
+, msgpack-numpy
+, freetype-py
+, python-bidi
+, arabic-reshaper
+, websockets
+, wxPython_4_2
+, markdown-it-py
+, requests
+, future
+, python-gitlab
+, gitpython
+, cryptography
+, astunparse
+, esprima
+, jedi
+, pyserial
+, opencv4
+, python-vlc
+, xlib
+, tables
+, javascripthon
+, pyparallel
+, ffpyplayer
+, qt6
+, pkg-config
+, ffmpeg-full
+, glibc
+}:
+
+buildPythonPackage rec {
+  pname = "psychopy";
+  version = "2023.2.4";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "psychopy";
+    repo = "psychopy";
+    rev = version;
+    hash = "sha256-2sE7CauMe7TlZocBFM/ftsTpSxTifHUyHTqy1rupn9A=";
+  };
+
+  nativeBuildInputs = [
+    qt6.wrapQtAppsHook
+    pkg-config
+  ];
+  propagatedBuildInputs = [
+    pdm-backend
+    distro
+    tomlkit
+    setuptools
+    six
+    packaging
+    numpy
+    scipy
+    matplotlib
+    pyglet
+    pillow
+    pyqt6
+    pandas
+    #questplus
+    openpyxl
+    xmlschema
+    soundfile
+    imageio
+    imageio-ffmpeg
+    psychtoolbox
+    gevent
+    psutil
+    pyzmq
+    ujson
+    msgpack
+    msgpack-numpy
+    freetype-py
+    python-bidi
+    arabic-reshaper
+    websockets
+    wxPython_4_2
+    markdown-it-py
+    requests
+    future
+    python-gitlab
+    gitpython
+    cryptography
+    astunparse
+    esprima
+    jedi
+    pyserial
+    opencv4
+    python-vlc
+    xlib
+    tables
+    javascripthon
+    pyparallel
+    ffpyplayer
+
+    qt6.qtbase
+    ffmpeg-full
+
+    #glibc
+    # alredy used in wxPython: wxGTK32 xorg.libXxf86vm pango
+  ];
+
+  meta = with lib; {
+    homepage = "https://www.psychopy.org";
+    description = "An graphical app for creating and running behavioural experiments";
+    license = with licenses; [ gpl3Plus ];
+    maintainers = with maintainers; [ annaaurora ];
+  };
+}
diff --git a/pkgs/development/python-modules/psychtoolbox/default.nix b/pkgs/development/python-modules/psychtoolbox/default.nix
new file mode 100644
index 000000000000..1f8817e00984
--- /dev/null
+++ b/pkgs/development/python-modules/psychtoolbox/default.nix
@@ -0,0 +1,53 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, numpy
+, xorg
+, alsa-lib
+, portaudio
+, pkg-config
+, libusb
+, ffmpeg-full
+, gamemode
+}:
+
+buildPythonPackage rec {
+  pname = "psychtoolbox";
+  version = "3.0.19.0";
+  format = "setuptools";
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-91l0spXWnx5PwI7xqPYq5+XH9GlDSTokF1UUyMjEGQ8=";
+  };
+
+  C_INCLUDE_PATH = "${libusb.dev}/include/libusb-1.0:${xorg.libXi.dev}/include:${xorg.libXext.dev}/include:${xorg.libXfixes.dev}/include";
+  nativeBuildInputs = [
+    pkg-config
+    ffmpeg-full
+  ];
+  buildInputs = [
+    xorg.libX11
+    alsa-lib
+    portaudio
+    libusb
+    xorg.libXi
+    ffmpeg-full
+  ];
+  propagatedBuildInputs = [
+    numpy
+  ];
+  postPatch = ''
+    echo $C_INCLUDE_PATH
+    substituteInPlace PsychSourceGL/Source/Linux/Base/gamemode_client.h \
+      --replace "libgamemode.so.0" "${gamemode.lib}/lib/libgamemode.so"
+    substituteInPlace PsychSourceGL/Source/Common/Screen/PsychWindowSupport.c \
+      --replace "libusb-1.0.so.0" "${libusb}/lib/libusb-1.0.so.0"
+  '';
+
+  meta = with lib; {
+    homepage = "https://psychtoolbox.org";
+    description = "A set of Matlab and GNU Octave functions for vision and neuroscience research";
+    license = with licenses; [ mit ];
+    maintainers = with maintainers; [ annaaurora ];
+  };
+}
diff --git a/pkgs/development/python-modules/pyparallel/default.nix b/pkgs/development/python-modules/pyparallel/default.nix
new file mode 100644
index 000000000000..0b2212bdf1d4
--- /dev/null
+++ b/pkgs/development/python-modules/pyparallel/default.nix
@@ -0,0 +1,21 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+}:
+
+buildPythonPackage rec {
+  pname = "pyparallel";
+  version = "0.2.2";
+  format = "wheel";
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-tVUCk69CpC17LhraEiTTw84vCbgOhUIYIOBoZVkIxhE=";
+  };
+
+  meta = with lib; {
+    homepage = "https://github.com/pyserial/pyparallel";
+    description = "Python parallel port access library";
+    license = with licenses; [ bsd3 ];
+    maintainers = with maintainers; [ annaaurora ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4a53cacef4ee..ffd4a3dd7222 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6284,6 +6284,8 @@ with pkgs;
 
   ps_mem = callPackage ../tools/system/ps_mem { };
 
+  psychopy = with python3Packages; toPythonApplication psychopy;
+
   pscale = callPackage ../development/tools/pscale { };
 
   pulsarctl = callPackage ../tools/admin/pulsarctl { };
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3c40cdc0b7c9..37ec0e3d1d10 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3417,6 +3417,8 @@ self: super: with self; {
 
   dugong = callPackage ../development/python-modules/dugong { };
 
+  dukpy = callPackage ../development/python-modules/dukpy { };
+
   dulwich = callPackage ../development/python-modules/dulwich {
     inherit (pkgs) gnupg;
   };
@@ -3942,6 +3944,8 @@ self: super: with self; {
 
   ffmpy = callPackage ../development/python-modules/ffmpy { };
 
+  ffpyplayer = callPackage ../development/python-modules/ffpyplayer { };
+
   fiblary3-fork = callPackage ../development/python-modules/fiblary3-fork { };
 
   fido2 = callPackage ../development/python-modules/fido2 { };
@@ -5701,6 +5705,8 @@ self: super: with self; {
 
   javaproperties = callPackage ../development/python-modules/javaproperties { };
 
+  javascripthon = callPackage ../development/python-modules/javascripthon { };
+
   jax = callPackage ../development/python-modules/jax { };
 
   jax-jumpy = callPackage ../development/python-modules/jax-jumpy { };
@@ -9818,8 +9824,12 @@ self: super: with self; {
 
   psutil-home-assistant = callPackage ../development/python-modules/psutil-home-assistant { };
 
+  psychopy = callPackage ../development/python-modules/psychopy { };
+
   psychrolib = callPackage ../development/python-modules/psychrolib { };
 
+  psychtoolbox = callPackage ../development/python-modules/psychtoolbox { };
+
   psycopg = callPackage ../development/python-modules/psycopg { };
 
   psycopg2 = callPackage ../development/python-modules/psycopg2 { };
@@ -10847,6 +10857,8 @@ self: super: with self; {
 
   pypandoc = callPackage ../development/python-modules/pypandoc { };
 
+  pyparallel = callPackage ../development/python-modules/pyparallel { };
+
   pyparser = callPackage ../development/python-modules/pyparser { };
 
   pyparsing = callPackage ../development/python-modules/pyparsing { };
