From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] diffoscope: move to by-name
Date: Sat, 01 Mar 2025 23:14:28 +0000
Message-ID: <386253.patch.caa398587f5e@nixpkgs.nixlore.dev>
In-Reply-To: <386253@nixpkgs.nixlore.dev>
References: <386253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386253/commits/caa398587f5e60dc16c1b0bfb06c7e055c884630
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/diffoscope/ignore_links.patch |  20 +
 .../di/diffoscope/list-missing-tools.sh       |  23 ++
 pkgs/by-name/di/diffoscope/package.nix        | 341 ++++++++++++++++++
 pkgs/tools/misc/diffoscope/default.nix        | 341 ------------------
 pkgs/tools/misc/diffoscope/ignore_links.patch |  20 -
 .../misc/diffoscope/list-missing-tools.sh     |  23 --
 pkgs/top-level/all-packages.nix               |   4 -
 7 files changed, 384 insertions(+), 388 deletions(-)
 create mode 100644 pkgs/by-name/di/diffoscope/ignore_links.patch
 create mode 100755 pkgs/by-name/di/diffoscope/list-missing-tools.sh
 create mode 100644 pkgs/by-name/di/diffoscope/package.nix
 delete mode 100644 pkgs/tools/misc/diffoscope/default.nix
 delete mode 100644 pkgs/tools/misc/diffoscope/ignore_links.patch
 delete mode 100755 pkgs/tools/misc/diffoscope/list-missing-tools.sh

diff --git a/pkgs/by-name/di/diffoscope/ignore_links.patch b/pkgs/by-name/di/diffoscope/ignore_links.patch
new file mode 100644
index 000000000000..2830acdd9655
--- /dev/null
+++ b/pkgs/by-name/di/diffoscope/ignore_links.patch
@@ -0,0 +1,20 @@
+diff --git a/diffoscope/comparators/directory.py b/diffoscope/comparators/directory.py
+index 5f34d62..36999a3 100644
+--- a/diffoscope/comparators/directory.py
++++ b/diffoscope/comparators/directory.py
+@@ -77,6 +77,7 @@ else:
+         FILE_RE = re.compile(r"^\s*File:.*$")
+         DEVICE_RE = re.compile(r"Device: [0-9a-f]+h/[0-9]+d\s+")
+         INODE_RE = re.compile(r"Inode: [0-9]+\s+")
++        LINKS_RE = re.compile(r"Links: [0-9]+\s+")
+         ACCESS_TIME_RE = re.compile(r"^Access: [0-9]{4}-[0-9]{2}-[0-9]{2}.*$")
+         CHANGE_TIME_RE = re.compile(r"^Change: [0-9]{4}-[0-9]{2}-[0-9]{2}.*$")
+         BIRTH_TIME_RE = re.compile(r"^\s*Birth:.*$")
+@@ -86,6 +87,7 @@ else:
+             line = Stat.FILE_RE.sub("", line)
+             line = Stat.DEVICE_RE.sub("", line)
+             line = Stat.INODE_RE.sub("", line)
++            line = Stat.LINKS_RE.sub("", line)
+             line = Stat.ACCESS_TIME_RE.sub("", line)
+             line = Stat.CHANGE_TIME_RE.sub("", line)
+             line = Stat.BIRTH_TIME_RE.sub("", line)
diff --git a/pkgs/by-name/di/diffoscope/list-missing-tools.sh b/pkgs/by-name/di/diffoscope/list-missing-tools.sh
new file mode 100755
index 000000000000..5f4d118cfed7
--- /dev/null
+++ b/pkgs/by-name/di/diffoscope/list-missing-tools.sh
@@ -0,0 +1,23 @@
+#!/usr/bin/env bash
+
+# This script lists all the optional command-line tools that diffoscope can use
+# (i.e. `diffoscope --list-tools`) but are missing from the Nix expression.
+
+diffoscope=$(nix-build --no-out-link -E 'with import ./. {}; diffoscope.override { enableBloat = true; }')/bin/diffoscope
+
+required=$($diffoscope --list-tools | \
+    grep '^External-Tools-Required:' | \
+    cut -d ' ' -f2- | \
+    tr -d ,)
+
+# Uber-hacky!
+pathScript=$(cat $diffoscope | grep PATH)
+
+export PATH=$(nix-build --no-out-link -A which)/bin
+eval "$pathScript"
+
+for tool in $required; do
+    if ! which $tool >/dev/null 2>&1; then
+        echo $tool
+    fi
+done | sort
diff --git a/pkgs/by-name/di/diffoscope/package.nix b/pkgs/by-name/di/diffoscope/package.nix
new file mode 100644
index 000000000000..0e8c65a8c5d0
--- /dev/null
+++ b/pkgs/by-name/di/diffoscope/package.nix
@@ -0,0 +1,341 @@
+{
+  lib,
+  stdenv,
+  aapt,
+  abootimg,
+  acl,
+  apksigcopier,
+  apksigner,
+  apktool,
+  binutils-unwrapped-all-targets,
+  bzip2,
+  cbfstool,
+  cdrkit,
+  colord,
+  colordiff,
+  coreutils,
+  cpio,
+  db,
+  diffutils,
+  docutils,
+  dtc,
+  e2fsprogs,
+  enableBloat ? true,
+  enjarify,
+  fetchurl,
+  file,
+  findutils,
+  fontforge-fonttools,
+  ffmpeg,
+  fpc,
+  gettext,
+  ghc,
+  ghostscriptX,
+  giflib,
+  gnumeric,
+  gnupg,
+  gnutar,
+  gzip,
+  hdf5,
+  help2man,
+  html2text,
+  imagemagick,
+  installShellFiles,
+  jdk8,
+  libarchive,
+  libcaca,
+  libxmlb,
+  llvm,
+  lz4,
+  lzip,
+  mono,
+  ocaml,
+  odt2txt,
+  oggvideotools,
+  openssh,
+  openssl,
+  pdftk,
+  perl,
+  pgpdump,
+  poppler-utils,
+  procyon,
+  python3,
+  qemu,
+  R,
+  sng,
+  sqlite,
+  squashfsTools,
+  systemdUkify,
+  tcpdump,
+  ubootTools,
+  unzip,
+  wabt,
+  xmlbeans,
+  xxd,
+  xz,
+  zip,
+  zstd,
+  binwalk,
+  # updater only
+  writeScript,
+}:
+
+let
+  python = python3.override {
+    self = python;
+    packageOverrides = final: prev: {
+      # version 4 or newer would log the following error but tests currently don't fail because radare2 is disabled
+      # ValueError: argument TNULL is not a TLSH hex string
+      tlsh = prev.tlsh.overridePythonAttrs (
+        { src, ... }:
+        let
+          version = "3.19.1";
+        in
+        {
+          inherit version;
+          src = src.override {
+            tag = version;
+            hash = "sha256-ZYEjT/yShfA4+zpbGOtaFOx1nSSOWPtMvskPhHv3c9U=";
+          };
+        }
+      );
+    };
+  };
+in
+
+# Note: when upgrading this package, please run the list-missing-tools.sh script as described below!
+python.pkgs.buildPythonApplication rec {
+  pname = "diffoscope";
+  version = "289";
+
+  src = fetchurl {
+    url = "https://diffoscope.org/archive/diffoscope-${version}.tar.bz2";
+    hash = "sha256-EvIUBGXuZjzZHjNAwLWNhLrqAM73DDKr/py2mX6vt3M=";
+  };
+
+  outputs = [
+    "out"
+    "man"
+  ];
+
+  patches = [ ./ignore_links.patch ];
+
+  postPatch = ''
+    # When generating manpage, use the installed version
+    substituteInPlace doc/Makefile --replace-fail "../bin" "$out/bin"
+
+    substituteInPlace diffoscope/comparators/apk.py \
+      --replace-fail "from androguard.core.bytecodes import apk" "from androguard.core import apk"
+  '';
+
+  nativeBuildInputs = [
+    docutils
+    help2man
+    installShellFiles
+  ];
+
+  # Most of the non-Python dependencies here are optional command-line tools for various file-format parsers.
+  # To help figuring out what's missing from the list, run: ./pkgs/tools/misc/diffoscope/list-missing-tools.sh
+  #
+  # Still missing these tools:
+  # Android-specific tools:
+  # dexdump
+  # Darwin-specific tools:
+  # lipo
+  # otool
+  # Other tools:
+  # docx2txt <- makes tests broken:
+  # > FAILED tests/comparators/test_docx.py::test_diff - IndexError: list index out of range
+  # > FAILED tests/comparators/test_docx.py::test_compare_non_existing - AssertionError
+  # radare2
+  # > FAILED tests/comparators/test_elf_decompiler.py::test_ghidra_diff - IndexError: list index out of range
+  # > FAILED tests/comparators/test_elf_decompiler.py::test_radare2_diff - AssertionError
+  # > FAILED tests/comparators/test_macho_decompiler.py::test_ghidra_diff - assert 0 == 1
+  # > FAILED tests/comparators/test_macho_decompiler.py::test_radare2_diff - AssertionError
+  #
+  # We filter automatically all packages for the host platform (some dependencies are not supported on Darwin, aarch64, etc.).
+  # Packages which are marked broken for a platform are not automatically filtered to avoid accidentally removing them without noticing it.
+  pythonPath = lib.filter (lib.meta.availableOn stdenv.hostPlatform) (
+    [
+      acl
+      binutils-unwrapped-all-targets
+      bzip2
+      cdrkit
+      colordiff
+      coreutils
+      cpio
+      db
+      diffutils
+      dtc
+      e2fsprogs
+      file
+      findutils
+      fontforge-fonttools
+      gettext
+      gnutar
+      gzip
+      html2text
+      libarchive
+      libxmlb
+      lz4
+      lzip
+      openssl
+      pgpdump
+      sng
+      sqlite
+      squashfsTools
+      unzip
+      xxd
+      xz
+      zip
+      zstd
+    ]
+    ++ (with python.pkgs; [
+      argcomplete
+      python-debian
+      defusedxml
+      jsbeautifier
+      jsondiff
+      libarchive-c
+      progressbar33
+      pypdf
+      python-magic
+      pyxattr
+      rpm
+      tlsh
+    ])
+    ++ lib.optionals enableBloat (
+      [
+        aapt
+        abootimg
+        apksigcopier
+        apksigner
+        apktool
+        cbfstool
+        colord
+        enjarify
+        ffmpeg
+        fpc
+        ghc
+        ghostscriptX
+        giflib
+        gnumeric
+        gnupg
+        hdf5
+        imagemagick
+        jdk8
+        libcaca
+        llvm
+        mono
+        ocaml
+        odt2txt
+        openssh
+        pdftk
+        perl
+        poppler-utils
+        procyon
+        qemu
+        R
+        systemdUkify
+        tcpdump
+        ubootTools
+        wabt
+        xmlbeans
+        binwalk
+      ]
+      ++ (with python.pkgs; [
+        androguard
+        black
+        guestfs
+        h5py
+        pdfminer-six
+        r2pipe
+        # docx2txt, nixpkgs packages another project named the same, which does not work
+      ])
+      # oggvideotools is broken on Darwin, please put it back when it will be fixed?
+      ++ lib.optionals stdenv.hostPlatform.isLinux [ oggvideotools ]
+    )
+  );
+
+  nativeCheckInputs = with python.pkgs; [ pytestCheckHook ] ++ pythonPath;
+
+  pytestFlagsArray = [
+    # Always show more information when tests fail
+    "-vv"
+  ];
+
+  postInstall = ''
+    make -C doc
+    installManPage doc/diffoscope.1
+  '';
+
+  disabledTests =
+    [
+      "test_sbin_added_to_path"
+      "test_diff_meta"
+      "test_diff_meta2"
+
+      # Fails because it fails to determine llvm version
+      "test_item3_deflate_llvm_bitcode"
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      # Disable flaky tests on Darwin
+      "test_non_unicode_filename"
+      "test_listing"
+      "test_symlink_root"
+
+      # Appears to be a sandbox related issue
+      "test_trim_stderr_in_command"
+      # Seems to be a bug caused by having different versions of rdata than
+      # expected. Will file upstream.
+      "test_item_rdb"
+      # Caused by getting an otool command instead of llvm-objdump. Could be Nix
+      # setup, could be upstream bug. Will file upstream.
+      "test_libmix_differences"
+    ];
+
+  disabledTestPaths = lib.optionals stdenv.hostPlatform.isDarwin [
+    "tests/comparators/test_git.py"
+    "tests/comparators/test_java.py"
+    "tests/comparators/test_uimage.py"
+    "tests/comparators/test_device.py"
+    "tests/comparators/test_macho.py"
+  ];
+
+  passthru = {
+    updateScript = writeScript "update-diffoscope" ''
+      #!/usr/bin/env nix-shell
+      #!nix-shell -i bash -p curl pcre common-updater-scripts
+
+      set -eu -o pipefail
+
+      # Expect the text in format of "Latest release: 198 (31 Dec 2021)"'.
+      newVersion="$(curl -s https://diffoscope.org/ | pcregrep -o1 'Latest release: ([0-9]+)')"
+      update-source-version ${pname} "$newVersion"
+    '';
+  };
+
+  meta = with lib; {
+    description = "Perform in-depth comparison of files, archives, and directories";
+    longDescription = ''
+      diffoscope will try to get to the bottom of what makes files or directories
+      different. It will recursively unpack archives of many kinds and transform
+      various binary formats into more human readable form to compare them. It can
+      compare two tarballs, ISO images, or PDF just as easily. The differences can
+      be shown in a text or HTML report.
+
+      diffoscope is developed as part of the "reproducible builds" Debian
+      project and was formerly known as "debbindiff".
+    '';
+    homepage = "https://diffoscope.org/";
+    changelog = "https://diffoscope.org/news/diffoscope-${version}-released/";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [
+      dezgeg
+      danielfullmer
+      raitobezarius
+    ];
+    platforms = platforms.unix;
+    mainProgram = "diffoscope";
+  };
+}
diff --git a/pkgs/tools/misc/diffoscope/default.nix b/pkgs/tools/misc/diffoscope/default.nix
deleted file mode 100644
index f78403e05b10..000000000000
--- a/pkgs/tools/misc/diffoscope/default.nix
+++ /dev/null
@@ -1,341 +0,0 @@
-{
-  lib,
-  stdenv,
-  aapt,
-  abootimg,
-  acl,
-  apksigcopier,
-  apksigner,
-  apktool,
-  binutils-unwrapped-all-targets,
-  bzip2,
-  cbfstool,
-  cdrkit,
-  colord,
-  colordiff,
-  coreutils,
-  cpio,
-  db,
-  diffutils,
-  docutils,
-  dtc,
-  e2fsprogs,
-  enableBloat ? true,
-  enjarify,
-  fetchurl,
-  file,
-  findutils,
-  fontforge-fonttools,
-  ffmpeg,
-  fpc,
-  gettext,
-  ghc,
-  ghostscriptX,
-  giflib,
-  gnumeric,
-  gnupg,
-  gnutar,
-  gzip,
-  hdf5,
-  help2man,
-  html2text,
-  imagemagick,
-  installShellFiles,
-  jdk,
-  libarchive,
-  libcaca,
-  libxmlb,
-  llvm,
-  lz4,
-  lzip,
-  mono,
-  ocaml,
-  odt2txt,
-  oggvideotools,
-  openssh,
-  openssl,
-  pdftk,
-  perl,
-  pgpdump,
-  poppler-utils,
-  procyon,
-  python3,
-  qemu,
-  R,
-  sng,
-  sqlite,
-  squashfsTools,
-  systemdUkify,
-  tcpdump,
-  ubootTools,
-  unzip,
-  wabt,
-  xmlbeans,
-  xxd,
-  xz,
-  zip,
-  zstd,
-  binwalk,
-  # updater only
-  writeScript,
-}:
-
-let
-  python = python3.override {
-    self = python;
-    packageOverrides = final: prev: {
-      # version 4 or newer would log the following error but tests currently don't fail because radare2 is disabled
-      # ValueError: argument TNULL is not a TLSH hex string
-      tlsh = prev.tlsh.overridePythonAttrs (
-        { src, ... }:
-        let
-          version = "3.19.1";
-        in
-        {
-          inherit version;
-          src = src.override {
-            tag = version;
-            hash = "sha256-ZYEjT/yShfA4+zpbGOtaFOx1nSSOWPtMvskPhHv3c9U=";
-          };
-        }
-      );
-    };
-  };
-in
-
-# Note: when upgrading this package, please run the list-missing-tools.sh script as described below!
-python.pkgs.buildPythonApplication rec {
-  pname = "diffoscope";
-  version = "289";
-
-  src = fetchurl {
-    url = "https://diffoscope.org/archive/diffoscope-${version}.tar.bz2";
-    hash = "sha256-EvIUBGXuZjzZHjNAwLWNhLrqAM73DDKr/py2mX6vt3M=";
-  };
-
-  outputs = [
-    "out"
-    "man"
-  ];
-
-  patches = [ ./ignore_links.patch ];
-
-  postPatch = ''
-    # When generating manpage, use the installed version
-    substituteInPlace doc/Makefile --replace-fail "../bin" "$out/bin"
-
-    substituteInPlace diffoscope/comparators/apk.py \
-      --replace-fail "from androguard.core.bytecodes import apk" "from androguard.core import apk"
-  '';
-
-  nativeBuildInputs = [
-    docutils
-    help2man
-    installShellFiles
-  ];
-
-  # Most of the non-Python dependencies here are optional command-line tools for various file-format parsers.
-  # To help figuring out what's missing from the list, run: ./pkgs/tools/misc/diffoscope/list-missing-tools.sh
-  #
-  # Still missing these tools:
-  # Android-specific tools:
-  # dexdump
-  # Darwin-specific tools:
-  # lipo
-  # otool
-  # Other tools:
-  # docx2txt <- makes tests broken:
-  # > FAILED tests/comparators/test_docx.py::test_diff - IndexError: list index out of range
-  # > FAILED tests/comparators/test_docx.py::test_compare_non_existing - AssertionError
-  # radare2
-  # > FAILED tests/comparators/test_elf_decompiler.py::test_ghidra_diff - IndexError: list index out of range
-  # > FAILED tests/comparators/test_elf_decompiler.py::test_radare2_diff - AssertionError
-  # > FAILED tests/comparators/test_macho_decompiler.py::test_ghidra_diff - assert 0 == 1
-  # > FAILED tests/comparators/test_macho_decompiler.py::test_radare2_diff - AssertionError
-  #
-  # We filter automatically all packages for the host platform (some dependencies are not supported on Darwin, aarch64, etc.).
-  # Packages which are marked broken for a platform are not automatically filtered to avoid accidentally removing them without noticing it.
-  pythonPath = lib.filter (lib.meta.availableOn stdenv.hostPlatform) (
-    [
-      acl
-      binutils-unwrapped-all-targets
-      bzip2
-      cdrkit
-      colordiff
-      coreutils
-      cpio
-      db
-      diffutils
-      dtc
-      e2fsprogs
-      file
-      findutils
-      fontforge-fonttools
-      gettext
-      gnutar
-      gzip
-      html2text
-      libarchive
-      libxmlb
-      lz4
-      lzip
-      openssl
-      pgpdump
-      sng
-      sqlite
-      squashfsTools
-      unzip
-      xxd
-      xz
-      zip
-      zstd
-    ]
-    ++ (with python.pkgs; [
-      argcomplete
-      python-debian
-      defusedxml
-      jsbeautifier
-      jsondiff
-      libarchive-c
-      progressbar33
-      pypdf
-      python-magic
-      pyxattr
-      rpm
-      tlsh
-    ])
-    ++ lib.optionals enableBloat (
-      [
-        aapt
-        abootimg
-        apksigcopier
-        apksigner
-        apktool
-        cbfstool
-        colord
-        enjarify
-        ffmpeg
-        fpc
-        ghc
-        ghostscriptX
-        giflib
-        gnumeric
-        gnupg
-        hdf5
-        imagemagick
-        jdk
-        libcaca
-        llvm
-        mono
-        ocaml
-        odt2txt
-        openssh
-        pdftk
-        perl
-        poppler-utils
-        procyon
-        qemu
-        R
-        systemdUkify
-        tcpdump
-        ubootTools
-        wabt
-        xmlbeans
-        binwalk
-      ]
-      ++ (with python.pkgs; [
-        androguard
-        black
-        guestfs
-        h5py
-        pdfminer-six
-        r2pipe
-        # docx2txt, nixpkgs packages another project named the same, which does not work
-      ])
-      # oggvideotools is broken on Darwin, please put it back when it will be fixed?
-      ++ lib.optionals stdenv.hostPlatform.isLinux [ oggvideotools ]
-    )
-  );
-
-  nativeCheckInputs = with python.pkgs; [ pytestCheckHook ] ++ pythonPath;
-
-  pytestFlagsArray = [
-    # Always show more information when tests fail
-    "-vv"
-  ];
-
-  postInstall = ''
-    make -C doc
-    installManPage doc/diffoscope.1
-  '';
-
-  disabledTests =
-    [
-      "test_sbin_added_to_path"
-      "test_diff_meta"
-      "test_diff_meta2"
-
-      # Fails because it fails to determine llvm version
-      "test_item3_deflate_llvm_bitcode"
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [
-      # Disable flaky tests on Darwin
-      "test_non_unicode_filename"
-      "test_listing"
-      "test_symlink_root"
-
-      # Appears to be a sandbox related issue
-      "test_trim_stderr_in_command"
-      # Seems to be a bug caused by having different versions of rdata than
-      # expected. Will file upstream.
-      "test_item_rdb"
-      # Caused by getting an otool command instead of llvm-objdump. Could be Nix
-      # setup, could be upstream bug. Will file upstream.
-      "test_libmix_differences"
-    ];
-
-  disabledTestPaths = lib.optionals stdenv.hostPlatform.isDarwin [
-    "tests/comparators/test_git.py"
-    "tests/comparators/test_java.py"
-    "tests/comparators/test_uimage.py"
-    "tests/comparators/test_device.py"
-    "tests/comparators/test_macho.py"
-  ];
-
-  passthru = {
-    updateScript = writeScript "update-diffoscope" ''
-      #!/usr/bin/env nix-shell
-      #!nix-shell -i bash -p curl pcre common-updater-scripts
-
-      set -eu -o pipefail
-
-      # Expect the text in format of "Latest release: 198 (31 Dec 2021)"'.
-      newVersion="$(curl -s https://diffoscope.org/ | pcregrep -o1 'Latest release: ([0-9]+)')"
-      update-source-version ${pname} "$newVersion"
-    '';
-  };
-
-  meta = with lib; {
-    description = "Perform in-depth comparison of files, archives, and directories";
-    longDescription = ''
-      diffoscope will try to get to the bottom of what makes files or directories
-      different. It will recursively unpack archives of many kinds and transform
-      various binary formats into more human readable form to compare them. It can
-      compare two tarballs, ISO images, or PDF just as easily. The differences can
-      be shown in a text or HTML report.
-
-      diffoscope is developed as part of the "reproducible builds" Debian
-      project and was formerly known as "debbindiff".
-    '';
-    homepage = "https://diffoscope.org/";
-    changelog = "https://diffoscope.org/news/diffoscope-${version}-released/";
-    license = licenses.gpl3Plus;
-    maintainers = with maintainers; [
-      dezgeg
-      danielfullmer
-      raitobezarius
-    ];
-    platforms = platforms.unix;
-    mainProgram = "diffoscope";
-  };
-}
diff --git a/pkgs/tools/misc/diffoscope/ignore_links.patch b/pkgs/tools/misc/diffoscope/ignore_links.patch
deleted file mode 100644
index 2830acdd9655..000000000000
--- a/pkgs/tools/misc/diffoscope/ignore_links.patch
+++ /dev/null
@@ -1,20 +0,0 @@
-diff --git a/diffoscope/comparators/directory.py b/diffoscope/comparators/directory.py
-index 5f34d62..36999a3 100644
---- a/diffoscope/comparators/directory.py
-+++ b/diffoscope/comparators/directory.py
-@@ -77,6 +77,7 @@ else:
-         FILE_RE = re.compile(r"^\s*File:.*$")
-         DEVICE_RE = re.compile(r"Device: [0-9a-f]+h/[0-9]+d\s+")
-         INODE_RE = re.compile(r"Inode: [0-9]+\s+")
-+        LINKS_RE = re.compile(r"Links: [0-9]+\s+")
-         ACCESS_TIME_RE = re.compile(r"^Access: [0-9]{4}-[0-9]{2}-[0-9]{2}.*$")
-         CHANGE_TIME_RE = re.compile(r"^Change: [0-9]{4}-[0-9]{2}-[0-9]{2}.*$")
-         BIRTH_TIME_RE = re.compile(r"^\s*Birth:.*$")
-@@ -86,6 +87,7 @@ else:
-             line = Stat.FILE_RE.sub("", line)
-             line = Stat.DEVICE_RE.sub("", line)
-             line = Stat.INODE_RE.sub("", line)
-+            line = Stat.LINKS_RE.sub("", line)
-             line = Stat.ACCESS_TIME_RE.sub("", line)
-             line = Stat.CHANGE_TIME_RE.sub("", line)
-             line = Stat.BIRTH_TIME_RE.sub("", line)
diff --git a/pkgs/tools/misc/diffoscope/list-missing-tools.sh b/pkgs/tools/misc/diffoscope/list-missing-tools.sh
deleted file mode 100755
index 5f4d118cfed7..000000000000
--- a/pkgs/tools/misc/diffoscope/list-missing-tools.sh
+++ /dev/null
@@ -1,23 +0,0 @@
-#!/usr/bin/env bash
-
-# This script lists all the optional command-line tools that diffoscope can use
-# (i.e. `diffoscope --list-tools`) but are missing from the Nix expression.
-
-diffoscope=$(nix-build --no-out-link -E 'with import ./. {}; diffoscope.override { enableBloat = true; }')/bin/diffoscope
-
-required=$($diffoscope --list-tools | \
-    grep '^External-Tools-Required:' | \
-    cut -d ' ' -f2- | \
-    tr -d ,)
-
-# Uber-hacky!
-pathScript=$(cat $diffoscope | grep PATH)
-
-export PATH=$(nix-build --no-out-link -A which)/bin
-eval "$pathScript"
-
-for tool in $required; do
-    if ! which $tool >/dev/null 2>&1; then
-        echo $tool
-    fi
-done | sort
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 178a8aa4de1f..891c19f9a910 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3026,10 +3026,6 @@ with pkgs;
 
   dnsviz = python3Packages.callPackage ../tools/networking/dnsviz { };
 
-  diffoscope = callPackage ../tools/misc/diffoscope {
-    jdk = jdk8;
-  };
-
   diffoscopeMinimal = diffoscope.override {
     enableBloat = false;
   };
