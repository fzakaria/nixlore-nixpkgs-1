From: "MarcFontaine" <MarcFontaine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openwebrxplus: init at 1.2.82
Date: Tue, 22 Apr 2025 11:13:26 +0000
Message-ID: <400813.patch.2c36d2a80e77@nixpkgs.nixlore.dev>
In-Reply-To: <400813@nixpkgs.nixlore.dev>
References: <400813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400813/commits/2c36d2a80e7744386ecca5ae4c5658a6e3d065d1
X-GitHub-Login: MarcFontaine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cs/csdr-lu/package.nix           |  48 ++++++
 pkgs/by-name/cs/csdreti/package.nix           |  40 +++++
 pkgs/by-name/op/openwebrxplus/package.nix     | 153 ++++++++++++++++++
 .../python-modules/pycsdr-lu/default.nix      |  31 ++++
 .../python-modules/pycsdreti/default.nix      |  48 ++++++
 pkgs/top-level/all-packages.nix               |  11 ++
 pkgs/top-level/python-packages.nix            |   6 +-
 7 files changed, 336 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/cs/csdr-lu/package.nix
 create mode 100644 pkgs/by-name/cs/csdreti/package.nix
 create mode 100644 pkgs/by-name/op/openwebrxplus/package.nix
 create mode 100644 pkgs/development/python-modules/pycsdr-lu/default.nix
 create mode 100644 pkgs/development/python-modules/pycsdreti/default.nix

diff --git a/pkgs/by-name/cs/csdr-lu/package.nix b/pkgs/by-name/cs/csdr-lu/package.nix
new file mode 100644
index 000000000000..f4f1b6bb8fc3
--- /dev/null
+++ b/pkgs/by-name/cs/csdr-lu/package.nix
@@ -0,0 +1,48 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  cmake,
+  pkg-config,
+  fftwFloat,
+  libsamplerate,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "csdr-lu";
+  version = "0.18.29";
+
+  src = fetchFromGitHub {
+    owner = "luarvique";
+    repo = "csdr";
+    rev = "a10bd230fc42f71a0736a82b5e7997674923a5ea";
+    hash = "sha256-eutqE8tc6/6oLDGZ+AVw0A1Sy3zg+ModtP9e9H4anFM=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+
+  propagatedBuildInputs = [
+    fftwFloat
+    libsamplerate
+  ];
+
+  hardeningDisable = lib.optional stdenv.isAarch64 "format";
+
+  postFixup = ''
+    substituteInPlace "$out"/lib/pkgconfig/csdr.pc \
+      --replace '=''${prefix}//' '=/' \
+      --replace '=''${exec_prefix}//' '=/'
+  '';
+
+  meta = with lib; {
+    homepage = "https://github.com/jketterl/csdr";
+    description = "A simple DSP library and command-line tool for Software Defined Radio";
+    license = licenses.gpl3Only;
+    platforms = platforms.unix;
+    broken = stdenv.isDarwin;
+    maintainers = teams.c3d2.members;
+  };
+}
diff --git a/pkgs/by-name/cs/csdreti/package.nix b/pkgs/by-name/cs/csdreti/package.nix
new file mode 100644
index 000000000000..2cf190ebb864
--- /dev/null
+++ b/pkgs/by-name/cs/csdreti/package.nix
@@ -0,0 +1,40 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  cmake,
+  pkg-config,
+  csdr,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "csdreit";
+  version = "0.0.11";
+
+  src = fetchFromGitHub {
+    owner = "luarvique";
+    repo = "csdr-eti";
+    rev = "a52651366276c382fbe87131d44c37642de65e7f";
+    hash = "sha256-AozYR19jr6v2V3UPZ4U+cXdU7uVN/lvWYicz0lA3mpY=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+
+  propagatedBuildInputs = [
+    csdr
+  ];
+
+  hardeningDisable = lib.optional stdenv.isAarch64 "format";
+
+  meta = with lib; {
+    homepage = "https://github.com/jketterl/csdreti";
+    description = "A simple DSP library and command-line tool for Software Defined Radio";
+    license = licenses.gpl3Only;
+    platforms = platforms.unix;
+    broken = stdenv.isDarwin;
+    maintainers = teams.c3d2.members;
+  };
+}
diff --git a/pkgs/by-name/op/openwebrxplus/package.nix b/pkgs/by-name/op/openwebrxplus/package.nix
new file mode 100644
index 000000000000..3ab887a145fa
--- /dev/null
+++ b/pkgs/by-name/op/openwebrxplus/package.nix
@@ -0,0 +1,153 @@
+{
+  stdenv,
+  lib,
+  buildPythonPackage,
+  buildPythonApplication,
+  fetchFromGitHub,
+  pkg-config,
+  cmake,
+  setuptools,
+  libsamplerate,
+  fftwFloat,
+  rtl-sdr,
+  soapysdr-with-plugins,
+  csdr-lu,
+  csdreti,
+  pycsdr-lu,
+  pycsdreti,
+  pydigiham,
+  direwolf,
+  sox,
+  wsjtx,
+  codecserver,
+}:
+
+let
+
+  paho-mqtt_1 = buildPythonPackage rec {
+    pname = "paho-mqtt";
+    version = "1.6.1";
+    format = "setuptools";
+
+    src = fetchFromGitHub {
+      owner = "eclipse";
+      repo = "paho.mqtt.python";
+      rev = "v${version}";
+      hash = "sha256-9nH6xROVpmI+iTKXfwv2Ar1PAmWbEunI3HO0pZyK6Rg=";
+    };
+
+    doCheck = false;
+
+    meta = with lib; {
+      description = "MQTT version 3.1.1 client class";
+      homepage = "https://eclipse.org/paho";
+      license = licenses.epl10;
+      maintainers = with maintainers; [
+      ];
+    };
+  };
+
+  js8py = buildPythonPackage rec {
+    pname = "js8py";
+    version = "0.1.1";
+
+    src = fetchFromGitHub {
+      owner = "jketterl";
+      repo = pname;
+      rev = version;
+      sha256 = "1j80zclg1cl5clqd00qqa16prz7cyc32bvxqz2mh540cirygq24w";
+    };
+
+    pythonImportsCheck = [
+      "js8py"
+      "test"
+    ];
+
+    meta = with lib; {
+      homepage = "https://github.com/jketterl/js8py";
+      description = "A library to decode the output of the js8 binary of JS8Call";
+      license = licenses.gpl3Only;
+      maintainers = teams.c3d2.members;
+    };
+  };
+
+  owrx_connector = stdenv.mkDerivation rec {
+    pname = "owrx_connector";
+    version = "0.6.5";
+
+    src = fetchFromGitHub {
+      owner = "luarvique";
+      repo = pname;
+      rev = "870285269143048f850151346980942a12ccf24b";
+      sha256 = "sha256-e0VEv9t4gVDxJEbDJm1aKSJeqlmhT/QimC3x4JJ6ke8=";
+    };
+
+    nativeBuildInputs = [
+      cmake
+      pkg-config
+    ];
+
+    buildInputs = [
+      libsamplerate
+      fftwFloat
+      csdr-lu
+      rtl-sdr
+      soapysdr-with-plugins
+    ];
+
+    meta = with lib; {
+      homepage = "https://github.com/jketterl/owrx_connector";
+      description = "A set of connectors that are used by OpenWebRX to interface with SDR hardware";
+      license = licenses.gpl3Only;
+      platforms = platforms.unix;
+      maintainers = teams.c3d2.members;
+    };
+  };
+
+in
+buildPythonApplication rec {
+  pname = "openwebrx";
+  version = "1.2.82";
+
+  src = fetchFromGitHub {
+    owner = "luarvique";
+    repo = "openwebrx";
+    rev = "0e13d5f290430d127cf0accd4e3c29e7435ee645";
+    hash = "sha256-fwU1aMsjMMiq3zffFs8tksnR5bhTdeoeDQTaaLM0p7M=";
+  };
+
+  propagatedBuildInputs = [
+    setuptools
+    csdr-lu
+    csdreti
+    pycsdr-lu
+    pycsdreti
+    pydigiham
+    js8py
+    soapysdr-with-plugins
+    owrx_connector
+    direwolf
+    sox
+    wsjtx
+    codecserver
+    paho-mqtt_1
+  ];
+
+  pythonImportsCheck = [
+    "csdr"
+    "owrx"
+    "test"
+  ];
+
+  passthru = {
+    inherit js8py owrx_connector;
+  };
+
+  meta = with lib; {
+    homepage = "https://github.com/jketterl/openwebrx";
+    description = "A simple DSP library and command-line tool for Software Defined Radio";
+    mainProgram = "openwebrx";
+    license = licenses.gpl3Only;
+    maintainers = teams.c3d2.members;
+  };
+}
diff --git a/pkgs/development/python-modules/pycsdr-lu/default.nix b/pkgs/development/python-modules/pycsdr-lu/default.nix
new file mode 100644
index 000000000000..ad04c0a85193
--- /dev/null
+++ b/pkgs/development/python-modules/pycsdr-lu/default.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  csdr-lu,
+}:
+
+buildPythonPackage rec {
+  pname = "pycsdr";
+
+  version = "0.18.29-lu";
+  src = fetchFromGitHub {
+    owner = "luarvique";
+    repo = "pycsdr";
+    rev = "7cfc6089305b054a5c0c8db404d3cb3ebbcb4513";
+    hash = "sha256-I43hmOZagzqXE45gUszi/nAWHL/cp2kE//knNIXJnyU=";
+  };
+
+  propagatedBuildInputs = [ csdr-lu ];
+
+  # has no tests
+  doCheck = false;
+  pythonImportsCheck = [ "pycsdr" ];
+
+  meta = {
+    homepage = "https://github.com/jketterl/pycsdr";
+    description = "bindings for the csdr library";
+    license = lib.licenses.gpl3Only;
+    maintainers = lib.teams.c3d2.members;
+  };
+}
diff --git a/pkgs/development/python-modules/pycsdreti/default.nix b/pkgs/development/python-modules/pycsdreti/default.nix
new file mode 100644
index 000000000000..14e27851b2e0
--- /dev/null
+++ b/pkgs/development/python-modules/pycsdreti/default.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  python,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  csdreti,
+  pycsdr,
+  fftw,
+}:
+
+buildPythonPackage rec {
+  pname = "pycsdreti";
+  version = "0.1.0-dev";
+  format = "setuptools";
+
+  src = fetchFromGitHub {
+    owner = "luarvique";
+    repo = "pycsdr-eti";
+    rev = "0bd15e1af1f8f232a2c8e9c4b623e146066113bb";
+    hash = "sha256-oQWbBfrX0y5jAy2c4RZJ1aQllKEJPpoFZhCLkC5Zg2w=";
+  };
+
+  propagatedBuildInputs = [
+    fftw
+    csdreti
+  ];
+  buildInputs = [
+    pycsdr
+    setuptools
+  ];
+
+  # make pycsdr header files available
+  preBuild = ''
+    ln -s ${pycsdr}/include/${python.libPrefix}/pycsdr src/pycsdr
+  '';
+
+  # has no tests
+  doCheck = false;
+  pythonImportsCheck = [ "pycsdr" ];
+
+  meta = {
+    homepage = "https://github.com/luarvique/pycsdr-eti";
+    description = "bindings for the csdreti library";
+    license = lib.licenses.gpl3Only;
+    maintainers = lib.teams.c3d2.members;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 33ca70966042..dc71a620c6bc 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10733,6 +10733,17 @@ with pkgs;
       ;
   };
 
+  openwebrxplus = callPackage ../by-name/op/openwebrxplus/package.nix {
+    inherit (python3Packages)
+      buildPythonPackage
+      buildPythonApplication
+      setuptools
+      pycsdr-lu
+      pycsdreti
+      pydigiham
+      ;
+  };
+
   pcre = callPackage ../development/libraries/pcre { };
   pcre16 = res.pcre.override { variant = "pcre16"; };
   # pcre32 seems unused
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2a86891b0e65..462cbd3892ea 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12006,7 +12006,11 @@ self: super: with self; {
 
   pycryptodomex = callPackage ../development/python-modules/pycryptodomex { };
 
-  pycsdr = callPackage ../development/python-modules/pycsdr { };
+  pycsdr = callPackage ../development/python-modules/pycsdr { csdr = pkgs.csdr; };
+
+  pycsdr-lu = callPackage ../development/python-modules/pycsdr-lu { };
+
+  pycsdreti = callPackage ../development/python-modules/pycsdreti { };
 
   pyct = callPackage ../development/python-modules/pyct { };
 
