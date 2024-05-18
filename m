From: "MyGitHubBlueberry" <MyGitHubBlueberry@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pywal16 package added
Date: Sat, 18 May 2024 13:47:32 +0000
Message-ID: <312666.patch.6ccd73fab040@nixpkgs.nixlore.dev>
In-Reply-To: <312666@nixpkgs.nixlore.dev>
References: <312666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312666/commits/6ccd73fab040a3d0960b652f3036592b289ef0c4
X-GitHub-Login: MyGitHubBlueberry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |  5 ++
 .../python-modules/pywal16/convert.patch      | 21 +++++++
 .../python-modules/pywal16/default.nix        | 56 +++++++++++++++++++
 .../python-modules/pywal16/feh.patch          | 39 +++++++++++++
 4 files changed, 121 insertions(+)
 create mode 100644 pkgs/development/python-modules/pywal16/convert.patch
 create mode 100644 pkgs/development/python-modules/pywal16/default.nix
 create mode 100644 pkgs/development/python-modules/pywal16/feh.patch

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index d38d6fadc05d..95847956f864 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -14071,6 +14071,11 @@
     githubId = 6295090;
     name = "Mats";
   };
+  mygithubblueberry = {
+    github = "MyGitHubBlueberry";
+    githubId = 105305430;
+    name = "Maksim Brozik";
+  };
   mynacol = {
     github = "Mynacol";
     githubId = 26695166;
diff --git a/pkgs/development/python-modules/pywal16/convert.patch b/pkgs/development/python-modules/pywal16/convert.patch
new file mode 100644
index 000000000000..999bc1abeaf1
--- /dev/null
+++ b/pkgs/development/python-modules/pywal16/convert.patch
@@ -0,0 +1,21 @@
+diff --git a/pywal/backends/wal.py b/pywal/backends/wal.py
+index a75fdc5..4339680 100644
+--- a/pywal/backends/wal.py
++++ b/pywal/backends/wal.py
+@@ -21,15 +21,7 @@ def imagemagick(color_count, img, magick_command):
+
+ def has_im():
+     """Check to see if the user has im installed."""
+-    if shutil.which("magick"):
+-        return ["magick", "convert"]
+-
+-    if shutil.which("convert"):
+-        return ["convert"]
+-
+-    logging.error("Imagemagick wasn't found on your system.")
+-    logging.error("Try another backend. (wal --backend)")
+-    sys.exit(1)
++    return ["@convert@"]
+
+
+ def gen_colors(img):
diff --git a/pkgs/development/python-modules/pywal16/default.nix b/pkgs/development/python-modules/pywal16/default.nix
new file mode 100644
index 000000000000..875230025a12
--- /dev/null
+++ b/pkgs/development/python-modules/pywal16/default.nix
@@ -0,0 +1,56 @@
+# This package is almost copy-paset of original Pywal's
+# So, I give credit to Fresheyeball, as to maintainer
+# Please, feel free to maintain this (I don't know what I'm doing)
+
+
+{ lib, 
+  python3,
+  fetchPypi, 
+  imagemagick, 
+  feh, 
+  ...
+}:
+
+python3.pkgs.buildPythonPackage rec {
+  pname = "pywal";
+  version = "3.3.0";
+  format = "setuptools";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1drha9kshidw908k7h3gd9ws2bl64ms7bjcsa83pwb3hqa9bkspg";
+  };
+
+  patches = [
+    ./feh.patch
+    ./convert.patch
+  ];
+
+  postPatch = ''
+    substituteInPlace pywal/backends/wal.py --subst-var-by convert "${imagemagick}/bin/convert"
+    substituteInPlace pywal/wallpaper.py --subst-var-by feh "${feh}/bin/feh"
+  '';
+
+  preCheck = ''
+    mkdir tmp
+    HOME=$PWD/tmp
+
+    for f in tests/test_export.py tests/test_util.py ; do
+      substituteInPlace "$f" \
+        --replace '/tmp/' "$TMPDIR/"
+    done
+  '';
+
+  # installPhase = ''
+  #   mkdir -p ${HOME}/.local/bin/
+  # '';
+
+  meta = {
+      description = "16 colors fork of pywal";
+      mainProgram = "wal";
+      homepage = "https://github.com/eylles/pywal16";
+      changelog = "https://github.com/eylles/pywal16/blob/${version}/CHANGELOG.md";
+      license = lib.licenses.mit;
+      maintainers = with lib.maintainers; [ MyGitHubBlueberry ]; /* i am affraid of maintaining this; I would love to change it "Fresheyeball", but idk if i am allowed to */
+  };
+}
diff --git a/pkgs/development/python-modules/pywal16/feh.patch b/pkgs/development/python-modules/pywal16/feh.patch
new file mode 100644
index 000000000000..985e601d6257
--- /dev/null
+++ b/pkgs/development/python-modules/pywal16/feh.patch
@@ -0,0 +1,39 @@
+commit c31faa212e09aa62c232d9008e05976b1cdc9ee5
+Author: Frederik Rietdijk <fridh@fridh.nl>
+Date:   Wed Dec 26 12:54:32 2018 +0100
+
+    nix: hardcode feh
+
+diff --git a/pywal/wallpaper.py b/pywal/wallpaper.py
+index ba61e66..fad34f7 100644
+--- a/pywal/wallpaper.py
++++ b/pywal/wallpaper.py
+@@ -47,27 +47,7 @@ def xfconf(path, img):
+ 
+ def set_wm_wallpaper(img):
+     """Set the wallpaper for non desktop environments."""
+-    if shutil.which("feh"):
+-        util.disown(["feh", "--bg-fill", img])
+-
+-    elif shutil.which("nitrogen"):
+-        util.disown(["nitrogen", "--set-zoom-fill", img])
+-
+-    elif shutil.which("bgs"):
+-        util.disown(["bgs", "-z", img])
+-
+-    elif shutil.which("hsetroot"):
+-        util.disown(["hsetroot", "-fill", img])
+-
+-    elif shutil.which("habak"):
+-        util.disown(["habak", "-mS", img])
+-
+-    elif shutil.which("display"):
+-        util.disown(["display", "-backdrop", "-window", "root", img])
+-
+-    else:
+-        logging.error("No wallpaper setter found.")
+-        return
++    return util.disown(["@feh@", "--bg-fill", img])
+ 
+ 
+ def set_desktop_wallpaper(desktop, img):
