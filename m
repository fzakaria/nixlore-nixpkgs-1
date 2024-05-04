From: "Tom Hubrecht" <tom@hubrecht.ovh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/17] indico: init at 3.3.1
Date: Sat, 04 May 2024 16:54:50 +0000
Message-ID: <309071.patch.b270031a32c7@nixpkgs.nixlore.dev>
In-Reply-To: <309071@nixpkgs.nixlore.dev>
References: <309071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309071/commits/b270031a32c73dd23027b22ce3e7611b5983a63c
X-GitHub-Login: Tom-Hubrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/indico/01-setup.patch |  13 ++
 pkgs/by-name/in/indico/package.nix    | 215 ++++++++++++++++++++++++++
 2 files changed, 228 insertions(+)
 create mode 100644 pkgs/by-name/in/indico/01-setup.patch
 create mode 100644 pkgs/by-name/in/indico/package.nix

diff --git a/pkgs/by-name/in/indico/01-setup.patch b/pkgs/by-name/in/indico/01-setup.patch
new file mode 100644
index 000000000000..ed14bd06bcf2
--- /dev/null
+++ b/pkgs/by-name/in/indico/01-setup.patch
@@ -0,0 +1,13 @@
+diff --git a/setup.py b/setup.py
+index efbb4adabe..1cfb52ebb7 100644
+--- a/setup.py
++++ b/setup.py
+@@ -37,7 +37,7 @@ class BuildWithTranslations(build):
+             if not os.path.exists(po_file):
+                 continue
+             with open(os.devnull, 'w') as devnull:
+-                output = subprocess.check_output(['npx', 'react-jsx-i18n', 'compile', po_file], stderr=devnull)
++                output = subprocess.check_output(['@reactJsxI18n@', 'compile', po_file], stderr=devnull)
+             json.loads(output)  # just to be sure the JSON is valid
+             with open(json_file, 'wb') as f:
+                 f.write(output)
diff --git a/pkgs/by-name/in/indico/package.nix b/pkgs/by-name/in/indico/package.nix
new file mode 100644
index 000000000000..0e46bcf9e25d
--- /dev/null
+++ b/pkgs/by-name/in/indico/package.nix
@@ -0,0 +1,215 @@
+{
+  lib,
+  python3,
+  fetchFromGitHub,
+  fetchPypi,
+  substituteAll,
+  react-jsx-i18n,
+}:
+
+let
+  python3Packages =
+    (python3.override {
+      packageOverrides = self: super: {
+        # The migration to SA2 is not done yet
+        sqlalchemy = self.sqlalchemy_1_4;
+
+        flask-sqlalchemy = super.flask-sqlalchemy.overridePythonAttrs (old: rec {
+          version = "3.0.5";
+          src = fetchPypi {
+            pname = "flask_sqlalchemy";
+            inherit version;
+            hash = "sha256-xXZeWMoUVAG1IQbA9GF4VpJDxdolVWviwjHsxghnxbE=";
+          };
+        });
+      };
+    }).pkgs;
+in
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "indico";
+  version = "3.3.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "indico";
+    repo = "indico";
+    rev = "v${version}";
+    hash = "sha256-SSfjJFU54P9WnYRFGjs71w89Ecm3eXjYOJiZNaxcidg=";
+  };
+
+  patches = [
+    (substituteAll {
+      src = ./01-setup.patch;
+      reactJsxI18n = lib.getExe react-jsx-i18n;
+    })
+  ];
+
+  nativeBuildInputs = with python3.pkgs; [
+    pythonRelaxDepsHook
+    setuptools
+    wheel
+  ];
+
+  propagatedBuildInputs = with python3Packages; [
+    alembic
+    amqp
+    asttokens
+    async-timeout
+    attrs
+    authlib
+    babel
+    bcrypt
+    billiard
+    bleach
+    blinker
+    brotli
+    cachelib
+    cachetools
+    captcha
+    celery
+    certifi
+    cffi
+    chardet
+    charset-normalizer
+    click
+    click-didyoumean
+    click-plugins
+    click-repl
+    colorclass
+    cryptography
+    cssselect2
+    decorator
+    deprecated
+    distro
+    dnspython
+    email-validator
+    executing
+    feedgen
+    flask
+    flask-babel
+    flask-caching
+    flask-cors
+    flask-limiter
+    flask-marshmallow
+    flask-migrate
+    flask-multipass
+    flask-pluginengine
+    flask-sqlalchemy
+    flask-webpackext
+    flask-wtf
+    fonttools
+    google-auth
+    greenlet
+    hiredis
+    html2text
+    html5lib
+    icalendar
+    idna
+    importlib-metadata
+    importlib-resources
+    indico-fonts
+    ipython
+    itsdangerous
+    jedi
+    jinja2
+    jsonschema
+    jsonschema-specifications
+    kombu
+    limits
+    lxml
+    mako
+    markdown
+    markdown-it-py
+    markupsafe
+    marshmallow
+    marshmallow-dataclass
+    marshmallow-enum
+    marshmallow-oneofschema
+    marshmallow-sqlalchemy
+    matplotlib-inline
+    mdurl
+    mypy-extensions
+    ordered-set
+    packaging
+    parso
+    pexpect
+    pillow
+    prompt-toolkit
+    psycopg2
+    ptyprocess
+    pure-eval
+    pyasn1
+    pyasn1-modules
+    pycountry
+    pycparser
+    pydyf
+    pygments
+    pynpm
+    pypdf
+    pyphen
+    pypng
+    python-dateutil
+    pytz
+    pywebpack
+    pyyaml
+    qrcode
+    redis
+    referencing
+    reportlab
+    requests
+    rich
+    rpds-py
+    rsa
+    sentry-sdk
+    simplejson
+    six
+    speaklater
+    sqlalchemy_1_4
+    stack-data
+    terminaltables
+    tinycss2
+    traitlets
+    translitcodec
+    typing-extensions
+    typing-inspect
+    tzdata
+    ua-parser
+    urllib3
+    vine
+    wcwidth
+    weasyprint
+    webargs
+    webencodings
+    werkzeug
+    wrapt
+    wtforms
+    wtforms-dateutil
+    wtforms-sqlalchemy
+    xlsxwriter
+    zipp
+    zopfli
+  ];
+
+  pythonRelaxDeps = [
+    "cachelib"
+    "celery"
+    "email-validator"
+    "lxml"
+    "pycountry"
+    "pyphen"
+    "reportlab"
+    "urllib3"
+  ];
+
+  pythonImportsCheck = [ "indico" ];
+
+  meta = {
+    description = "Indico - A feature-rich event management system, made @ CERN, the place where the Web was born";
+    homepage = "https://github.com/indico/indico";
+    changelog = "https://github.com/indico/indico/blob/${src.rev}/CHANGES.rst";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ thubrecht ];
+    mainProgram = "indico";
+  };
+}
