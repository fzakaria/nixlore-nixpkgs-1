From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] pysolfc: migrate to by-name
Date: Sat, 13 Jul 2024 20:59:13 +0000
Message-ID: <326917.patch.5fd7c97d4238@nixpkgs.nixlore.dev>
In-Reply-To: <326917@nixpkgs.nixlore.dev>
References: <326917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326917/commits/5fd7c97d423813e0570a043fbc194e9a5f932bba
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/py/pysolfc/package.nix           | 67 ++++++++++++++++++
 pkgs/by-name/py/pysolfc/pysolfc-datadir.patch | 19 ++++++
 pkgs/games/pysolfc/default.nix                | 68 -------------------
 pkgs/games/pysolfc/pysolfc-datadir.patch      | 19 ------
 pkgs/top-level/all-packages.nix               |  2 -
 5 files changed, 86 insertions(+), 89 deletions(-)
 create mode 100644 pkgs/by-name/py/pysolfc/package.nix
 create mode 100644 pkgs/by-name/py/pysolfc/pysolfc-datadir.patch
 delete mode 100644 pkgs/games/pysolfc/default.nix
 delete mode 100644 pkgs/games/pysolfc/pysolfc-datadir.patch

diff --git a/pkgs/by-name/py/pysolfc/package.nix b/pkgs/by-name/py/pysolfc/package.nix
new file mode 100644
index 000000000000..2262c706992c
--- /dev/null
+++ b/pkgs/by-name/py/pysolfc/package.nix
@@ -0,0 +1,67 @@
+{ lib
+, fetchzip
+, python3Packages
+, desktop-file-utils
+, freecell-solver
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "pysolfc";
+  version = "2.21.0";
+
+  src = fetchzip {
+    url = "mirror://sourceforge/pysolfc/PySolFC-${version}.tar.xz";
+    hash = "sha256-Deye7KML5G6RZkth2veVgPOWZI8gnusEvszlrPTAhag=";
+  };
+
+  cardsets = fetchzip {
+    url = "mirror://sourceforge/pysolfc/PySolFC-Cardsets-2.2.tar.bz2";
+    hash = "sha256-mWJ0l9rvn9KeZ9rCWy7VjngJzJtSQSmG8zGcYFE4yM0=";
+  };
+
+  music = fetchzip {
+    url = "mirror://sourceforge/pysolfc/pysol-music-4.50.tar.xz";
+    hash = "sha256-sOl5U98aIorrQHJRy34s0HHaSW8hMUE7q84FMQAj5Yg=";
+  };
+
+  propagatedBuildInputs = with python3Packages; [
+    tkinter
+    six
+    random2
+    configobj
+    pysol-cards
+    attrs
+    pycotap
+    # optional :
+    pygame
+    freecell-solver
+    pillow
+  ];
+
+  patches = [
+    ./pysolfc-datadir.patch
+  ];
+
+  nativeBuildInputs = [ desktop-file-utils ];
+  postPatch = ''
+    desktop-file-edit --set-key Icon --set-value ${placeholder "out"}/share/icons/pysol01.png data/pysol.desktop
+    desktop-file-edit --set-key Comment --set-value "${meta.description}" data/pysol.desktop
+  '';
+
+  postInstall = ''
+    mkdir $out/share/PySolFC/cardsets
+    cp -r $cardsets/* $out/share/PySolFC/cardsets
+    cp -r $music/data/music $out/share/PySolFC
+  '';
+
+  # No tests in archive
+  doCheck = false;
+
+  meta = with lib; {
+    description = "A collection of more than 1000 solitaire card games";
+    mainProgram = "pysol.py";
+    homepage = "https://pysolfc.sourceforge.io";
+    license = licenses.gpl3;
+    maintainers = with maintainers; [ kierdavis ];
+  };
+}
diff --git a/pkgs/by-name/py/pysolfc/pysolfc-datadir.patch b/pkgs/by-name/py/pysolfc/pysolfc-datadir.patch
new file mode 100644
index 000000000000..d9f1cf4e09f5
--- /dev/null
+++ b/pkgs/by-name/py/pysolfc/pysolfc-datadir.patch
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
diff --git a/pkgs/games/pysolfc/default.nix b/pkgs/games/pysolfc/default.nix
deleted file mode 100644
index fc0f95f6d831..000000000000
--- a/pkgs/games/pysolfc/default.nix
+++ /dev/null
@@ -1,68 +0,0 @@
-{ lib
-, fetchzip
-, buildPythonApplication
-, python3Packages
-, desktop-file-utils
-, freecell-solver
-}:
-
-buildPythonApplication rec {
-  pname = "pysolfc";
-  version = "2.21.0";
-
-  src = fetchzip {
-    url = "mirror://sourceforge/pysolfc/PySolFC-${version}.tar.xz";
-    hash = "sha256-Deye7KML5G6RZkth2veVgPOWZI8gnusEvszlrPTAhag=";
-  };
-
-  cardsets = fetchzip {
-    url = "mirror://sourceforge/pysolfc/PySolFC-Cardsets-2.2.tar.bz2";
-    hash = "sha256-mWJ0l9rvn9KeZ9rCWy7VjngJzJtSQSmG8zGcYFE4yM0=";
-  };
-
-  music = fetchzip {
-    url = "mirror://sourceforge/pysolfc/pysol-music-4.50.tar.xz";
-    hash = "sha256-sOl5U98aIorrQHJRy34s0HHaSW8hMUE7q84FMQAj5Yg=";
-  };
-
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
-
-  patches = [
-    ./pysolfc-datadir.patch
-  ];
-
-  nativeBuildInputs = [ desktop-file-utils ];
-  postPatch = ''
-    desktop-file-edit --set-key Icon --set-value ${placeholder "out"}/share/icons/pysol01.png data/pysol.desktop
-    desktop-file-edit --set-key Comment --set-value "${meta.description}" data/pysol.desktop
-  '';
-
-  postInstall = ''
-    mkdir $out/share/PySolFC/cardsets
-    cp -r $cardsets/* $out/share/PySolFC/cardsets
-    cp -r $music/data/music $out/share/PySolFC
-  '';
-
-  # No tests in archive
-  doCheck = false;
-
-  meta = with lib; {
-    description = "A collection of more than 1000 solitaire card games";
-    mainProgram = "pysol.py";
-    homepage = "https://pysolfc.sourceforge.io";
-    license = licenses.gpl3;
-    maintainers = with maintainers; [ kierdavis ];
-  };
-}
diff --git a/pkgs/games/pysolfc/pysolfc-datadir.patch b/pkgs/games/pysolfc/pysolfc-datadir.patch
deleted file mode 100644
index d9f1cf4e09f5..000000000000
--- a/pkgs/games/pysolfc/pysolfc-datadir.patch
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
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b2018bdc1ec2..e9ae8f0f2518 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -36612,8 +36612,6 @@ with pkgs;
 
   powermanga = callPackage ../games/powermanga { };
 
-  pysolfc = python3Packages.callPackage ../games/pysolfc { };
-
   qq = callPackage ../applications/networking/instant-messengers/qq { };
 
   qqwing = callPackage ../games/qqwing { };
