From: =?utf-8?q?Matthias_Ri=C3=9Fe?= <m.risse@fz-juelich.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] mss: init at 9.1.0
Date: Thu, 13 Jun 2024 15:13:19 +0000
Message-ID: <319585.patch.0355a088ab08@nixpkgs.nixlore.dev>
In-Reply-To: <319585@nixpkgs.nixlore.dev>
References: <319585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319585/commits/0355a088ab089437f4e67a5dca09b766fe11a240
X-GitHub-Login: matrss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ms/mss/fix-git-repo-error.patch |  27 ++++
 pkgs/by-name/ms/mss/package.nix              | 133 +++++++++++++++++++
 2 files changed, 160 insertions(+)
 create mode 100644 pkgs/by-name/ms/mss/fix-git-repo-error.patch
 create mode 100644 pkgs/by-name/ms/mss/package.nix

diff --git a/pkgs/by-name/ms/mss/fix-git-repo-error.patch b/pkgs/by-name/ms/mss/fix-git-repo-error.patch
new file mode 100644
index 000000000000..88ce7446c223
--- /dev/null
+++ b/pkgs/by-name/ms/mss/fix-git-repo-error.patch
@@ -0,0 +1,27 @@
+diff --git a/tests/constants.py b/tests/constants.py
+index be503bf8..bc6d2a48 100644
+--- a/tests/constants.py
++++ b/tests/constants.py
+@@ -29,17 +29,13 @@ import os
+ import fs
+ from fs.tempfs import TempFS
+ 
++import git
+ try:
+-    import git
+-except ImportError:
+-    SHA = ""
+-else:
+     repo = git.Repo(os.path.dirname(os.path.realpath(__file__)), search_parent_directories=True)
+-    try:
+-        SHA = repo.head.object.hexsha[0:10]
+-    except ValueError:
+-        # mounted dir in docker container and owner is not root
+-        SHA = ""
++    SHA = repo.head.object.hexsha[0:10]
++except (ValueError, git.InvalidGitRepositoryError):
++    # source under test is not a git repository
++    SHA = ""
+ 
+ CACHED_CONFIG_FILE = None
+ SERVER_CONFIG_FILE = "mswms_settings.py"
diff --git a/pkgs/by-name/ms/mss/package.nix b/pkgs/by-name/ms/mss/package.nix
new file mode 100644
index 000000000000..3d534f4b2bcf
--- /dev/null
+++ b/pkgs/by-name/ms/mss/package.nix
@@ -0,0 +1,133 @@
+{ lib
+, fetchFromGitHub
+, hdf4
+, libtiff
+, python3
+, qt5
+}:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "MSS";
+  version = "9.1.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "Open-MSS";
+    repo = "MSS";
+    rev = version;
+    hash = "sha256-3TMnEvjxv5B0/1LYsLe/QcEtJSGeOeHMxRnGLz/QKY0=";
+  };
+
+  patches = [
+    ./fix-git-repo-error.patch
+  ];
+
+  nativeBuildInputs = with python3.pkgs; [
+    future
+    qt5.wrapQtAppsHook
+  ];
+
+  propagatedBuildInputs = with python3.pkgs; [
+    basemap
+    cftime
+    chameleon
+    dbus-python
+    defusedxml
+    email-validator
+    execnet
+    fastkml
+    flask
+    flask-cors
+    flask-httpauth
+    flask-login
+    flask-mail
+    flask-migrate
+    flask-socketio
+    flask-sqlalchemy
+    flask-wtf
+    fs
+    fs_filepicker
+    gitpython
+    gpxpy
+    hdf4
+    isodate
+    itsdangerous
+    keyring
+    libtiff
+    lxml
+    markdown
+    matplotlib
+    metpy
+    multidict
+    netcdf4
+    owslib
+    passlib
+    pillow
+    pint
+    psycopg2
+    pycountry
+    pyjwt
+    pymysql
+    pyqt5
+    pysaml2
+    python-engineio
+    python-slugify
+    python-socketio
+    requests
+    scipy
+    shapely
+    skyfield
+    skyfield-data
+    sqlalchemy
+    tkinter
+    unicodecsv
+    validate-email
+    websocket-client
+    werkzeug
+    xmlsec
+    xstatic
+    xstatic-bootstrap
+    xstatic-jquery
+  ];
+
+  nativeCheckInputs = with python3.pkgs; [
+    eventlet
+    mock
+    pynco
+    pytest-qt
+    pytestCheckHook
+  ];
+
+  preCheck = ''
+    export HOME=$(mktemp -d)
+    export QT_PLUGIN_PATH="${qt5.qtbase.bin}/${qt5.qtbase.qtPluginPrefix}"
+    export QT_QPA_PLATFORM_PLUGIN_PATH="${qt5.qtbase.bin}/lib/qt-${qt5.qtbase.version}/plugins";
+    export QT_QPA_PLATFORM=offscreen
+  '';
+
+  # Both test_milestone_url and test_download_progress require network access
+  disabledTests = [
+    "test_download_progress"
+    "test_milestone_url"
+  ];
+
+  # The tests in these files are flaky (they also make problems upstream)
+  disabledTestFiles = [
+    "tests/_test_msui/test_sideview.py"
+    "tests/_test_msui/test_topview.py"
+    "tests/_test_msui/test_wms_control.py"
+  ];
+
+  # Properly wrap the pyqt application
+  dontWrapQtApps = true;
+  preFixup = ''
+    wrapQtApp "$out/bin/msui"
+  '';
+
+  meta = with lib; {
+    description = "QT application, OGC web map server, collaboration server to plan atmospheric research flights";
+    homepage = "https://github.com/Open-MSS/MSS";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ matrss ];
+  };
+}
