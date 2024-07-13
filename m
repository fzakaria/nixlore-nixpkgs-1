From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] pysolfc: rework
Date: Sat, 13 Jul 2024 20:59:14 +0000
Message-ID: <326917.patch.838c0aaf4a07@nixpkgs.nixlore.dev>
In-Reply-To: <326917@nixpkgs.nixlore.dev>
References: <326917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326917/commits/838c0aaf4a07f643b084d5f6a8945c653f9509c9
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- detach sources acquisition
- explicitly set optional dependencies
- get rid of rec (by using recursive argset)
- use new Python framework
- modify postPatch
- passthru
  - test version
- get rid of nested with
- meta
  - description
  - longDescription
  - license
- add AndersonTorres as maintainer
---
 .../py/pysolfc/0000-pysolfc-datadir.patch     |  19 +++
 pkgs/by-name/py/pysolfc/package.nix           | 136 +++++++++++-------
 pkgs/by-name/py/pysolfc/pysolfc-datadir.patch |  19 ---
 pkgs/by-name/py/pysolfc/sources.nix           |  42 ++++++
 4 files changed, 142 insertions(+), 74 deletions(-)
 create mode 100644 pkgs/by-name/py/pysolfc/0000-pysolfc-datadir.patch
 delete mode 100644 pkgs/by-name/py/pysolfc/pysolfc-datadir.patch
 create mode 100644 pkgs/by-name/py/pysolfc/sources.nix

diff --git a/pkgs/by-name/py/pysolfc/0000-pysolfc-datadir.patch b/pkgs/by-name/py/pysolfc/0000-pysolfc-datadir.patch
new file mode 100644
index 000000000000..d9f1cf4e09f5
--- /dev/null
+++ b/pkgs/by-name/py/pysolfc/0000-pysolfc-datadir.patch
@@ -0,0 +1,19 @@
+diff --git a/pysollib/util.py b/pysollib/util.py
+index 8de3f00..26f4bc7 100644
+--- a/pysollib/util.py
++++ b/pysollib/util.py
+@@ -110,13 +110,7 @@ class DataLoader:
+         head, tail = os.path.split(argv0)
+         if not head:
+             head = os.curdir
+-        # dir where placed startup script
+-        path.append(head)
+-        path.append(os.path.join(head, "data"))
+-        path.append(os.path.join(head, os.pardir, "data"))
+-        # dir where placed pysol package
+-        path.append(os.path.join(sys.path[0], "data"))
+-        path.append(os.path.join(sys.path[0], "pysollib", "data"))
++        path.append(os.path.join(head, "..", "share", "PySolFC"))
+         # from settings.py
+         path.extend(DATA_DIRS)
+         # check path for valid directories
diff --git a/pkgs/by-name/py/pysolfc/package.nix b/pkgs/by-name/py/pysolfc/package.nix
index 2262c706992c..7517232eb58a 100644
--- a/pkgs/by-name/py/pysolfc/package.nix
+++ b/pkgs/by-name/py/pysolfc/package.nix
@@ -1,67 +1,93 @@
-{ lib
-, fetchzip
-, python3Packages
-, desktop-file-utils
-, freecell-solver
+{
+  lib,
+  callPackage,
+  desktop-file-utils,
+  fetchzip,
+  freecell-solver,
+  python3Packages,
+  testers,
+  # Configurable options
+  withFreecellSolver ? true,
+  withPillow ? true,
+  withPygame ? true,
 }:
 
-python3Packages.buildPythonApplication rec {
-  pname = "pysolfc";
-  version = "2.21.0";
+let
+  sources = callPackage ./sources.nix { };
+  self = python3Packages.buildPythonApplication {
+    inherit (sources.pysolfc) pname version src;
+    pyproject = true;
 
-  src = fetchzip {
-    url = "mirror://sourceforge/pysolfc/PySolFC-${version}.tar.xz";
-    hash = "sha256-Deye7KML5G6RZkth2veVgPOWZI8gnusEvszlrPTAhag=";
-  };
+    patches = [
+      ./0000-pysolfc-datadir.patch
+    ];
 
-  cardsets = fetchzip {
-    url = "mirror://sourceforge/pysolfc/PySolFC-Cardsets-2.2.tar.bz2";
-    hash = "sha256-mWJ0l9rvn9KeZ9rCWy7VjngJzJtSQSmG8zGcYFE4yM0=";
-  };
+    dependencies = with python3Packages; ([
+      attrs
+      configobj
+      pycotap
+      pysol-cards
+      random2
+      six
+      tkinter
+    ] ++ lib.optionals withPillow [
+      pillow
+    ] ++ lib.optionals withPygame [
+      pygame
+    ]);
 
-  music = fetchzip {
-    url = "mirror://sourceforge/pysolfc/pysol-music-4.50.tar.xz";
-    hash = "sha256-sOl5U98aIorrQHJRy34s0HHaSW8hMUE7q84FMQAj5Yg=";
-  };
+    build-system = [ python3Packages.setuptools ];
+
+    nativeBuildInputs = [ desktop-file-utils ];
+
+    propagatedBuildInputs = lib.optionals withFreecellSolver [
+      freecell-solver
+    ];
+
+    # No tests in archive
+    doCheck = false;
 
-  propagatedBuildInputs = with python3Packages; [
-    tkinter
-    six
-    random2
-    configobj
-    pysol-cards
-    attrs
-    pycotap
-    # optional :
-    pygame
-    freecell-solver
-    pillow
-  ];
+    postPatch = ''
+      desktop-file-edit \
+        --set-key Icon \
+        --set-value ${placeholder "out"}/share/icons/pysol01.png data/pysol.desktop
+    '';
 
-  patches = [
-    ./pysolfc-datadir.patch
-  ];
+    postInstall = ''
+      mkdir -p $out/share/PySolFC/cardsets
+      cp -r ${sources.cardsets.src}/* $out/share/PySolFC/cardsets
+      cp -r ${sources.music.src}/data/music $out/share/PySolFC
+    '';
 
-  nativeBuildInputs = [ desktop-file-utils ];
-  postPatch = ''
-    desktop-file-edit --set-key Icon --set-value ${placeholder "out"}/share/icons/pysol01.png data/pysol.desktop
-    desktop-file-edit --set-key Comment --set-value "${meta.description}" data/pysol.desktop
-  '';
+    passthru = {
+      tests.version = testers.testVersion {
+        package = self;
+        command = "pysol.py --version";
+      };
+    };
 
-  postInstall = ''
-    mkdir $out/share/PySolFC/cardsets
-    cp -r $cardsets/* $out/share/PySolFC/cardsets
-    cp -r $music/data/music $out/share/PySolFC
-  '';
+    meta = {
+      homepage = "https://pysolfc.sourceforge.io";
+      description = "Solitaire game collection writen in Python";
+      longDescription = ''
+        PySol Fan Club Edition (PySolFC) is a collection of more than 1200
+        solitaire card games. It is a fork of PySol Solitaire.
 
-  # No tests in archive
-  doCheck = false;
+        There are games that use the 52 card International Pattern deck, games
+        for the 78 card Tarock deck, eight and ten suit Ganjifa games, Hanafuda
+        games, Matrix games, Mahjongg games, and games for an original
+        hexadecimal-based deck.
 
-  meta = with lib; {
-    description = "A collection of more than 1000 solitaire card games";
-    mainProgram = "pysol.py";
-    homepage = "https://pysolfc.sourceforge.io";
-    license = licenses.gpl3;
-    maintainers = with maintainers; [ kierdavis ];
+        Its features include a modern look and feel (uses the TTk widget set),
+        multiple card sets and tableau backgrounds, sound, unlimited undo,
+        player statistics, a hint system, demo games, a solitaire wizard,
+        support for user written plug-ins, an integrated HTML help browser, and
+        lots of documentation.
+      '';
+      license = lib.licenses.gpl3Plus;
+      mainProgram = "pysol.py";
+      maintainers = with lib.maintainers; [ kierdavis AndersonTorres ];
+    };
   };
-}
+in
+self
diff --git a/pkgs/by-name/py/pysolfc/pysolfc-datadir.patch b/pkgs/by-name/py/pysolfc/pysolfc-datadir.patch
deleted file mode 100644
index d9f1cf4e09f5..000000000000
--- a/pkgs/by-name/py/pysolfc/pysolfc-datadir.patch
+++ /dev/null
@@ -1,19 +0,0 @@
-diff --git a/pysollib/util.py b/pysollib/util.py
-index 8de3f00..26f4bc7 100644
---- a/pysollib/util.py
-+++ b/pysollib/util.py
-@@ -110,13 +110,7 @@ class DataLoader:
-         head, tail = os.path.split(argv0)
-         if not head:
-             head = os.curdir
--        # dir where placed startup script
--        path.append(head)
--        path.append(os.path.join(head, "data"))
--        path.append(os.path.join(head, os.pardir, "data"))
--        # dir where placed pysol package
--        path.append(os.path.join(sys.path[0], "data"))
--        path.append(os.path.join(sys.path[0], "pysollib", "data"))
-+        path.append(os.path.join(head, "..", "share", "PySolFC"))
-         # from settings.py
-         path.extend(DATA_DIRS)
-         # check path for valid directories
diff --git a/pkgs/by-name/py/pysolfc/sources.nix b/pkgs/by-name/py/pysolfc/sources.nix
new file mode 100644
index 000000000000..0683385bbad6
--- /dev/null
+++ b/pkgs/by-name/py/pysolfc/sources.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  fetchzip,
+}:
+
+{
+  pysolfc = let
+    self = {
+      pname = "pysolfc";
+      version = "2.21.0";
+      src = fetchzip {
+        url = "mirror://sourceforge/pysolfc/PySolFC-${self.version}.tar.xz";
+        hash = "sha256-Deye7KML5G6RZkth2veVgPOWZI8gnusEvszlrPTAhag=";
+      };
+    };
+  in
+    self;
+
+  cardsets = let
+    self = {
+      pname = "pysolfc-cardsets";
+      version = "2.2";
+      src = fetchzip {
+        url = "mirror://sourceforge/pysolfc/PySolFC-Cardsets-${self.version}.tar.bz2";
+        hash = "sha256-mWJ0l9rvn9KeZ9rCWy7VjngJzJtSQSmG8zGcYFE4yM0=";
+      };
+    };
+  in
+    self;
+
+  music = let
+    self = {
+      pname = "pysol-music";
+      version = "4.50";
+      src = fetchzip {
+        url = "mirror://sourceforge/pysolfc/pysol-music-${self.version}.tar.xz";
+        hash = "sha256-sOl5U98aIorrQHJRy34s0HHaSW8hMUE7q84FMQAj5Yg=";
+      };
+    };
+  in
+    self;
+}
