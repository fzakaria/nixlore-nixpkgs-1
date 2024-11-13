From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/12] archipelago: build from source
Date: Wed, 13 Nov 2024 01:00:01 +0000
Message-ID: <355563.patch.3d56bf2553d0@nixpkgs.nixlore.dev>
In-Reply-To: <355563@nixpkgs.nixlore.dev>
References: <355563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355563/commits/3d56bf2553d02b2d795b3631c1ea321af76e00d1
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/archipelago/fix-paths.patch   |  43 +++++
 pkgs/by-name/ar/archipelago/package.nix       | 182 ++++++++++++++++--
 .../ar/archipelago/stub-moduleupdate.patch    |  12 ++
 3 files changed, 218 insertions(+), 19 deletions(-)
 create mode 100644 pkgs/by-name/ar/archipelago/fix-paths.patch
 create mode 100644 pkgs/by-name/ar/archipelago/stub-moduleupdate.patch

diff --git a/pkgs/by-name/ar/archipelago/fix-paths.patch b/pkgs/by-name/ar/archipelago/fix-paths.patch
new file mode 100644
index 000000000000..abd3d55bc009
--- /dev/null
+++ b/pkgs/by-name/ar/archipelago/fix-paths.patch
@@ -0,0 +1,43 @@
+diff --git a/Utils.py b/Utils.py
+index f89330cf..b1a10d68 100644
+--- a/Utils.py
++++ b/Utils.py
+@@ -138,7 +138,7 @@ def local_path(*path: str) -> str:
+         import __main__
+         if hasattr(__main__, "__file__") and os.path.isfile(__main__.__file__):
+             # we are running in a normal Python environment
+-            local_path.cached_path = os.path.dirname(os.path.abspath(__main__.__file__))
++            local_path.cached_path = os.path.dirname('@ARCHI_LOCAL_PATH@')
+         else:
+             # pray
+             local_path.cached_path = os.path.abspath(".")
+@@ -175,8 +175,11 @@ def user_path(*path: str) -> str:
+                     not os.path.exists(local_path("manifest.json")) or \
+                     not filecmp.cmp(local_path("manifest.json"), user_path("manifest.json"), shallow=True):
+                 import shutil
++                def copy_fn(src, dst):
++                    shutil.copy2(src,dst)
++                    os.chmod(dst,0o755)
+                 for dn in ("Players", "data/sprites", "data/lua"):
+-                    shutil.copytree(local_path(dn), user_path(dn), dirs_exist_ok=True)
++                    shutil.copytree(local_path(dn), user_path(dn), dirs_exist_ok=True, copy_function=copy_fn)
+                 if not os.path.exists(local_path("manifest.json")):
+                     warnings.warn(f"Upgrading {user_path()} from something that is not a proper install")
+                 else:
+diff --git a/WebHostLib/__init__.py b/WebHostLib/__init__.py
+index fdf3037f..420adfbf 100644
+--- a/WebHostLib/__init__.py
++++ b/WebHostLib/__init__.py
+@@ -9,10 +9,10 @@ from flask_compress import Compress
+ from pony.flask import Pony
+ from werkzeug.routing import BaseConverter
+ 
+-from Utils import title_sorted
++from Utils import title_sorted, user_path
+ 
+ UPLOAD_FOLDER = os.path.relpath('uploads')
+-LOGS_FOLDER = os.path.relpath('logs')
++LOGS_FOLDER = user_path('webhost-logs')
+ os.makedirs(LOGS_FOLDER, exist_ok=True)
+ 
+ app = Flask(__name__)
diff --git a/pkgs/by-name/ar/archipelago/package.nix b/pkgs/by-name/ar/archipelago/package.nix
index 0bd4d1b6f00a..b675dea21101 100644
--- a/pkgs/by-name/ar/archipelago/package.nix
+++ b/pkgs/by-name/ar/archipelago/package.nix
@@ -1,37 +1,181 @@
 {
   lib,
-  appimageTools,
-  fetchurl,
+  fetchFromGitHub,
+  python311Packages,
+  xsel,
+  xclip,
+  mtdev,
   nix-update-script,
+  sni,
+  enemizer,
+  copyDesktopItems,
+  makeDesktopItem,
   extraPackages ? [ ],
 }:
 let
+  # Once next release is out, it should require the current version, so this can be removed
+  zilliandomizer_0_7_1 = python311Packages.zilliandomizer.overridePythonAttrs (old: rec {
+    version = "0.7.1";
+    src = (
+      old.src.override {
+        rev = "v${version}";
+        hash = "sha256-33WAScKQ9PMEmAy0/+mGKyh++wFLX36sbMCCszBOGC4=";
+      }
+    );
+  });
+in
+python311Packages.buildPythonApplication rec {
   pname = "archipelago";
   version = "0.5.0";
-  src = fetchurl {
-    url = "https://github.com/ArchipelagoMW/Archipelago/releases/download/${version}/Archipelago_${version}_linux-x86_64.AppImage";
-    hash = "sha256-Dw5BBfCthB9xUJXYmnmIwmqlT/L24QZnKyELLjPGNRA=";
+  pyproject = false;
+
+  src = fetchFromGitHub {
+    owner = "ArchipelagoMW";
+    repo = "Archipelago";
+    rev = version;
+    hash = "sha256-I6UHojEpC2/9bYK1khN1r+KsBTmU6zdsW8tpCYtB51I=";
   };
 
-  appimageContents = appimageTools.extractType2 { inherit pname version src; };
-in
-appimageTools.wrapType2 {
-  inherit pname version src;
-  extraPkgs =
-    pkgs:
+  patches = [
+    # Fix references to paths inside the package
+    ./fix-paths.patch
+    # Stub out the ModuleUpdate module
+    # So it doesn't try to update things at runtime.
+    ./stub-moduleupdate.patch
+  ];
+
+  postPatch = ''
+    # This is in a variable assignment, so `pythonRelaxDeps` doesn't work
+    substituteInPlace setup.py \
+      --replace-fail "cx-Freeze==7.0.0" "cx-Freeze"
+    # tested `pythonRelaxDeps`, it doesn't work on this
+    substituteInPlace requirements.txt \
+      --replace-fail "certifi>=2024.6.2" "certifi"
+    substituteInPlace worlds/_sc2common/requirements.txt \
+      --replace-fail "protobuf==3.20.3" "protobuf"
+    substituteInPlace Utils.py \
+      --replace-fail '@ARCHI_LOCAL_PATH@' "$out/lib/python/archipelago/"
+  '';
+
+  build-system = with python311Packages; [
+    setuptools
+    copyDesktopItems
+  ];
+
+  dependencies =
+    with python311Packages;
     [
-      pkgs.xsel
-      pkgs.xclip
-      pkgs.mtdev
+      aiohttp
+      astunparse
+      bokeh
+      bsdiff4
+      certifi
+      colorama
+      cymem
+      cython
+      docutils
+      factorio-rcon-py
+      flask
+      flask-compress
+      flask-limiter
+      flask-caching
+      jellyfish
+      jinja2
+      kivy
+      loguru
+      markupsafe
+      maseya-z3pr
+      mpyq
+      nest-asyncio
+      orjson
+      platformdirs
+      pillow
+      pony
+      portpicker
+      protobuf
+      pyevermizer
+      pymem
+      pyyaml
+      requests
+      s2clientprotocol
+      schema
+      setuptools
+      six
+      tkinter
+      typing-extensions
+      waitress
+      websockets
+      werkzeug
+      xxtea
+      zilliandomizer_0_7_1
+    ]
+    ++ [
+      # Non-python dependencies
+      xsel
+      xclip
+      mtdev
+      sni
     ]
     ++ extraPackages;
-  extraInstallCommands = ''
-    install -Dm444 ${appimageContents}/archipelago.desktop -t $out/share/applications
-    substituteInPlace $out/share/applications/archipelago.desktop \
-      --replace-fail 'opt/Archipelago/ArchipelagoLauncher' "archipelago"
-    cp -r ${appimageContents}/usr/share/icons $out/share
+
+  makeWrapperArgs = [
+    "--prefix PYTHONPATH : $program_PYTHONPATH"
+    "--prefix PYTHONPATH : $out/lib/python/archipelago/"
+    "--chdir $out/lib/python/archipelago"
+  ] ++ lib.optional (extraPackages != [ ]) "--prefix-each PATH : $extraPackages";
+
+  installPhase = ''
+    runHook preInstall
+
+    # We have to make the players folder, else it errors.
+    # This stays empty, though.
+    mkdir -p $out/lib/python/archipelago/Players
+    mkdir -p $out/bin/Players
+
+    mv {*.py,data,typings,worlds,requirements.txt,WebHostLib} $out/lib/python/archipelago/
+    # Will be copied to the user directory on first webhost launch, needs to be named config.yaml
+    mv 'docs/webhost configuration sample.yaml' $out/lib/python/archipelago/config.yaml
+
+    pushd $out/lib/python/archipelago
+    # add shebang to all python scripts in root
+    for f in *.py
+    do
+      sed -i '1 i #!/usr/bin/env python' $f
+      chmod +x $f
+    done
+    popd
+
+    ln $out/lib/python/archipelago/Launcher.py $out/bin/archipelago
+    chmod +x $out/bin/archipelago
+
+    ln $out/lib/python/archipelago/WebHost.py $out/bin/archipelago-webhost
+    chmod +x $out/bin/archipelago-webhost
+
+    # Need some extra directories and symlinks so things work correctly
+    ln -s $out/lib/python/archipelago/data $out/bin/data
+
+    # Will not launch from PATH, requires it to be symlinked instead.
+    ln -s ${lib.getExe sni} $out/lib/python/archipelago/SNI
+    mkdir $out/lib/python/archipelago/EnemizerCLI
+    ln -s ${lib.getExe enemizer} $out/lib/python/archipelago/EnemizerCLI/EnemizerCLI.Core
+
+    patchShebangs $out/lib/python/archipelago/
+
+    runHook postInstall
   '';
 
+  desktopItems = [
+    (makeDesktopItem {
+      name = "archipelago";
+      desktopName = "Archipelago";
+      comment = "Multi-Game Randomizer and Server";
+      exec = "archipelago";
+      type = "Application";
+      categories = [ "Game" ];
+      icon = "Archipelago";
+    })
+  ];
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
diff --git a/pkgs/by-name/ar/archipelago/stub-moduleupdate.patch b/pkgs/by-name/ar/archipelago/stub-moduleupdate.patch
new file mode 100644
index 000000000000..906ba5699327
--- /dev/null
+++ b/pkgs/by-name/ar/archipelago/stub-moduleupdate.patch
@@ -0,0 +1,12 @@
+diff --git a/ModuleUpdate.py b/ModuleUpdate.py
+index ed041bef..d58525c9 100644
+--- a/ModuleUpdate.py
++++ b/ModuleUpdate.py
+@@ -71,6 +71,7 @@ def install_pkg_resources(yes=False):
+ 
+ 
+ def update(yes: bool = False, force: bool = False) -> None:
++    return
+     global update_ran
+     if not update_ran:
+         update_ran = True
