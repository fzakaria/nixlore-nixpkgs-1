From: "nyukuru" <nicholasod@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] twitch-drops-miner: init at 0-unstable-2025-3-24
Date: Mon, 24 Mar 2025 08:24:24 +0000
Message-ID: <392653.patch.b5d9b9be1271@nixpkgs.nixlore.dev>
In-Reply-To: <392653@nixpkgs.nixlore.dev>
References: <392653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392653/commits/b5d9b9be12714f8cab6b561a95beda49cea8e552
X-GitHub-Login: nyukuru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../twitch-drops-miner/0001-data-paths.patch  | 14 +++
 .../0002-path-constants.patch                 | 29 ++++++
 .../0003-create-runtime-directory.patch       | 30 +++++++
 .../by-name/tw/twitch-drops-miner/package.nix | 89 +++++++++++++++++++
 4 files changed, 162 insertions(+)
 create mode 100644 pkgs/by-name/tw/twitch-drops-miner/0001-data-paths.patch
 create mode 100644 pkgs/by-name/tw/twitch-drops-miner/0002-path-constants.patch
 create mode 100644 pkgs/by-name/tw/twitch-drops-miner/0003-create-runtime-directory.patch
 create mode 100644 pkgs/by-name/tw/twitch-drops-miner/package.nix

diff --git a/pkgs/by-name/tw/twitch-drops-miner/0001-data-paths.patch b/pkgs/by-name/tw/twitch-drops-miner/0001-data-paths.patch
new file mode 100644
index 000000000000..951a6785d64a
--- /dev/null
+++ b/pkgs/by-name/tw/twitch-drops-miner/0001-data-paths.patch
@@ -0,0 +1,14 @@
+diff --git a/build.spec b/build.spec
+index 58ff4f7..b351e4c 100755
+--- a/build.spec
++++ b/build.spec
+@@ -60,6 +60,9 @@ if sys.platform == "linux":
+             "gi_typelibs",
+         )
+     )
++    datas.append((Path("@gtk3@/lib/girepository-1.0/Gtk-3.0.typelib"), "gi_typelibs"))
++    datas.append((Path("@tcl@/lib"), "_tcl_data"))
++    datas.append((Path("@tk@/lib"), "_tk_data"))
+     binaries.append((Path(f"/usr/lib/{arch}-linux-gnu/libayatana-appindicator3.so.1"), "."))
+ 
+     hiddenimports.extend([
diff --git a/pkgs/by-name/tw/twitch-drops-miner/0002-path-constants.patch b/pkgs/by-name/tw/twitch-drops-miner/0002-path-constants.patch
new file mode 100644
index 000000000000..707fdde374e7
--- /dev/null
+++ b/pkgs/by-name/tw/twitch-drops-miner/0002-path-constants.patch
@@ -0,0 +1,29 @@
+diff --git a/constants.py b/constants.py
+index df20268..fe632a9 100644
+--- a/constants.py
++++ b/constants.py
+@@ -46,14 +46,7 @@ def _resource_path(relative_path: Path | str) -> Path:
+ 
+     Works for dev and for PyInstaller.
+     """
+-    if IS_APPIMAGE:
+-        base_path = Path(sys.argv[0]).resolve().parent
+-    elif IS_PACKAGED:
+-        # PyInstaller's folder where the one-file app is unpacked
+-        meipass: str = getattr(sys, "_MEIPASS")
+-        base_path = Path(meipass)
+-    else:
+-        base_path = WORKING_DIR
++    base_path = Path("@out@/share")
+     return base_path.joinpath(relative_path)
+ 
+ 
+@@ -91,7 +84,7 @@ else:
+     SELF_PATH = Path(sys.argv[0]).resolve()
+     if SELF_PATH.stem == "pyinstaller" or SELF_PATH.name == "gui.py":
+         SELF_PATH = Path(__file__).with_name("main.py").resolve()
+-WORKING_DIR = SELF_PATH.parent
++WORKING_DIR = Path(os.path.expanduser("~/.local/share/twitch-drops-miner"))
+ # Development paths
+ VENV_PATH = Path(WORKING_DIR, "env")
+ SITE_PACKAGES_PATH = Path(VENV_PATH, SYS_SITE_PACKAGES)
diff --git a/pkgs/by-name/tw/twitch-drops-miner/0003-create-runtime-directory.patch b/pkgs/by-name/tw/twitch-drops-miner/0003-create-runtime-directory.patch
new file mode 100644
index 000000000000..398f2dd74ecf
--- /dev/null
+++ b/pkgs/by-name/tw/twitch-drops-miner/0003-create-runtime-directory.patch
@@ -0,0 +1,30 @@
+diff --git a/main.py b/main.py
+index 00d536f..119b514 100644
+--- a/main.py
++++ b/main.py
+@@ -7,6 +7,7 @@ from multiprocessing import freeze_support
+ if __name__ == "__main__":
+     freeze_support()
+     import io
++    import os
+     import sys
+     import signal
+     import asyncio
+@@ -27,7 +28,7 @@ if __name__ == "__main__":
+     from version import __version__
+     from exceptions import CaptchaRequired
+     from utils import lock_file, resource_path, set_root_icon
+-    from constants import LOGGING_LEVELS, SELF_PATH, FILE_FORMATTER, LOG_PATH, LOCK_PATH
++    from constants import LOGGING_LEVELS, SELF_PATH, FILE_FORMATTER, LOG_PATH, LOCK_PATH, WORKING_DIR
+ 
+     warnings.simplefilter("default", ResourceWarning)
+ 
+@@ -186,6 +187,8 @@ if __name__ == "__main__":
+ 
+     try:
+         # use lock_file to check if we're not already running
++        if not os.path.isdir(WORKING_DIR):
++            os.makedirs(WORKING_DIR)
+         success, file = lock_file(LOCK_PATH)
+         if not success:
+             # already running - exit
diff --git a/pkgs/by-name/tw/twitch-drops-miner/package.nix b/pkgs/by-name/tw/twitch-drops-miner/package.nix
new file mode 100644
index 000000000000..8ba65a89eede
--- /dev/null
+++ b/pkgs/by-name/tw/twitch-drops-miner/package.nix
@@ -0,0 +1,89 @@
+{
+  lib,
+  fetchFromGitHub,
+  python3Packages,
+
+  libayatana-appindicator,
+  tcl,
+  tk,
+  gtk3,
+
+  unstableGitUpdater,
+}:
+python3Packages.buildPythonApplication {
+  pname = "twitchdropsminer";
+  version = "0-unstable-2025-3-24";
+  format = "other";
+
+  src = fetchFromGitHub {
+    owner = "DevilXD";
+    repo = "TwitchDropsMiner";
+    rev = "714558965fce217005ef5ad2c11da90a6834e0b1";
+    hash = "sha256-2SrPXddWbNjh7F+mkrqFu9q1JVSJLVE6uajGFQbErU8=";
+  };
+
+  patches = [
+    ./0001-data-paths.patch
+    ./0002-path-constants.patch
+    ./0003-create-runtime-directory.patch
+  ];
+
+  postPatch = ''
+    substituteInPlace build.spec \
+      --subst-var-by "gtk3" "${gtk3}" \
+      --subst-var-by "tcl" "${tcl}" \
+      --subst-var-by "tk" "${tk}" \
+      --replace-fail "/usr/lib/{arch}-linux-gnu" "${libayatana-appindicator}/lib"
+
+    substituteInPlace constants.py \
+      --subst-var "out"
+  '';
+
+  dependencies = with python3Packages; [
+    tkinter
+    aiohttp
+    pillow
+    pystray
+    pygobject3
+    truststore
+  ];
+
+  buildInputs = [
+    libayatana-appindicator
+    gtk3
+  ];
+
+  nativeBuildInputs = [
+    python3Packages.pyinstaller
+  ];
+
+  buildPhase = ''
+    runHook preBuild
+
+    pyinstaller --clean --noconfirm build.spec
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin
+    mkdir -p $out/share
+    mv dist/Twitch\ Drops\ Miner\ \(by\ DevilXD\) $out/bin/twitch-drops-miner
+    mv icons $out/share/icons
+    mv lang $out/share/lang
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = unstableGitUpdater { };
+
+  meta = {
+    description = "GUI App to automine twitch drops";
+    homepage = "https://github.com/DevilXD/TwitchDropsMiner";
+    mainProgram = "twitch-drops-miner";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ nyukuru ];
+  };
+}
