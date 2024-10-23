From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] mediagoblin: init at 0.14.0
Date: Wed, 23 Oct 2024 00:03:03 +0000
Message-ID: <350578.patch.3442e32b1be9@nixpkgs.nixlore.dev>
In-Reply-To: <350578@nixpkgs.nixlore.dev>
References: <350578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350578/commits/3442e32b1be95228e4606125062446e530c76b0a
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/me/mediagoblin/bower-packages.nix |  13 ++
 pkgs/by-name/me/mediagoblin/package.nix       | 156 ++++++++++++++++++
 2 files changed, 169 insertions(+)
 create mode 100644 pkgs/by-name/me/mediagoblin/bower-packages.nix
 create mode 100644 pkgs/by-name/me/mediagoblin/package.nix

diff --git a/pkgs/by-name/me/mediagoblin/bower-packages.nix b/pkgs/by-name/me/mediagoblin/bower-packages.nix
new file mode 100644
index 000000000000..279a437a10ab
--- /dev/null
+++ b/pkgs/by-name/me/mediagoblin/bower-packages.nix
@@ -0,0 +1,13 @@
+{ fetchbower, buildEnv }:
+buildEnv {
+  name = "bower-env";
+  ignoreCollisions = true;
+  paths = [
+    (fetchbower "jquery" "2.1.4" "~2.1.3" "1ywrpk2xsr6ghkm3j9gfnl9r3jn6xarfamp99b0bcm57kq9fm2k0")
+    (fetchbower "video.js" "5.20.5" "~5.20.1" "1agvvid2valba7xxypknbb3k578jz8sa4rsmq5z2yc5010k3nkqp")
+    (fetchbower "videojs-resolution-switcher" "0.4.2" "~0.4.2"
+      "1bz2q1wwdglaxbb20fin9djgs1c71jywxhlrm16hm4bzg708ycaf"
+    )
+    (fetchbower "leaflet" "0.7.7" "~0.7.3" "0jim285bljmxxngpm3yx6bnnd10n2whwkgmmhzpcd1rdksnr5nca")
+  ];
+}
diff --git a/pkgs/by-name/me/mediagoblin/package.nix b/pkgs/by-name/me/mediagoblin/package.nix
new file mode 100644
index 000000000000..bf57c6916282
--- /dev/null
+++ b/pkgs/by-name/me/mediagoblin/package.nix
@@ -0,0 +1,156 @@
+{
+  lib,
+  buildBowerComponents,
+  fetchFromSourcehut,
+  gobject-introspection,
+  gst_all_1,
+  poppler_utils,
+  python3,
+  xorg,
+}:
+
+let
+  python = python3.override {
+    packageOverrides = final: prev: {
+      celery = prev.celery.overridePythonAttrs {
+        doCheck = false;
+      };
+      sqlalchemy = prev.sqlalchemy_1_4;
+    };
+  };
+
+  version = "0.14.0";
+  src = fetchFromSourcehut {
+    owner = "~mediagoblin";
+    repo = "mediagoblin";
+    rev = "v${version}";
+    fetchSubmodules = true;
+    hash = "sha256-Y1VnXLHEl6TR8nt+vKSfoCwleQ+oA2WPMN9q4fW9R3s=";
+  };
+
+  extlib = buildBowerComponents {
+    name = "mediagoblin-extlib";
+    generated = ./bower-packages.nix;
+    inherit src;
+  };
+in
+python.pkgs.buildPythonApplication rec {
+  pname = "mediagoblin";
+  inherit version src;
+
+  postPatch = ''
+    # https://git.sr.ht/~mediagoblin/mediagoblin/tree/bf61d38df21748aadb480c53fdd928647285e35f/item/.guix/modules/mediagoblin-package.scm#L60-62
+    cp mediagoblin/_version.py.in mediagoblin/_version.py
+    substituteInPlace mediagoblin/_version.py \
+      --replace-fail "@PACKAGE_VERSION@" "${version}"
+
+    # https://git.sr.ht/~mediagoblin/mediagoblin/tree/bf61d38df21748aadb480c53fdd928647285e35f/item/.guix/modules/mediagoblin-package.scm#L66-67
+    substituteInPlace mediagoblin/gmg_commands/__init__.py \
+      --replace-fail "ArgumentParser(" "ArgumentParser(prog=\"gmg\","
+  '';
+
+  nativeBuildInputs = [
+    gobject-introspection
+    python3.pkgs.babel
+    xorg.lndir
+  ];
+
+  build-system = with python.pkgs; [
+    setuptools
+  ];
+
+  dependencies = with python.pkgs; [
+    alembic
+    babel
+    bcrypt
+    celery
+    certifi
+    configobj
+    email-validator
+    exifread
+    feedgenerator
+    itsdangerous
+    jinja2
+    jsonschema
+    lxml-html-clean
+    markdown
+    oauthlib
+    pastescript
+    pillow
+    pyld
+    python-dateutil
+    requests
+    soundfile
+    sqlalchemy
+    unidecode
+    waitress
+    werkzeug
+    wtforms
+    wtforms-sqlalchemy
+
+    # undocumented and fails to start without
+    gst-python
+    pygobject3
+  ];
+
+  optional-dependencies =
+    with python.pkgs;
+    let
+      # not really documented in python build system
+      gst = with gst_all_1; [
+        # https://git.sr.ht/~mediagoblin/mediagoblin/tree/bf61d38df21748aadb480c53fdd928647285e35f/item/.guix/modules/mediagoblin-package.scm#L122-127
+        gst-libav
+        gst-plugins-bad
+        gst-plugins-base
+        gst-plugins-good
+        gst-plugins-ugly
+        gstreamer
+      ];
+    in
+    {
+      ascii = [ chardet ];
+      audio = [ numpy ] ++ gst;
+      ldap = [ python-ldap ];
+      openid = [ python3-openid ];
+      raw_image = [ py3exiv2 ];
+      video = [ pygobject3 ] ++ gst;
+    };
+
+  postBuild = ''
+    ./devtools/compile_translations.sh
+  '';
+
+  postInstall = ''
+    lndir -silent ${extlib}/bower_components/ $out/${python.sitePackages}/mediagoblin/static/extlib/
+
+    ln -rs $out/${python.sitePackages}/mediagoblin/static/extlib/jquery/dist/jquery.js $out/${python.sitePackages}/mediagoblin/static/js/extlib/jquery.js
+    ln -rs $out/${python.sitePackages}/mediagoblin/static/extlib/leaflet/dist/leaflet.css $out/${python.sitePackages}/mediagoblin/static/extlib/leaflet/leaflet.css
+    ln -rs $out/${python.sitePackages}/mediagoblin/static/extlib/leaflet/dist/leaflet.js $out/${python.sitePackages}/mediagoblin/static/extlib/leaflet/leaflet.js
+    ln -rs $out/${python.sitePackages}/mediagoblin/static/extlib/leaflet/dist/images/ $out/${python.sitePackages}/mediagoblin/static/extlib/leaflet/
+  '';
+
+  nativeCheckInputs =
+    with python.pkgs;
+    [
+      pytest-forked
+      pytest-xdist
+      pytestCheckHook
+      webtest
+
+      poppler_utils
+    ]
+    ++ lib.flatten (lib.attrValues optional-dependencies);
+
+  pythonImportsCheck = [ "mediagoblin" ];
+
+  passthru = {
+    inherit python;
+  };
+
+  meta = {
+    description = "Free software media publishing platform that anyone can run";
+    homepage = "https://mediagoblin.org/";
+    license = lib.licenses.agpl3Plus;
+    maintainers = lib.teams.c3d2.members;
+  };
+}
