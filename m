From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] python3Packages.gramps-web-api: init at 3.2.0
Date: Wed, 18 Jun 2025 11:18:27 +0000
Message-ID: <417806.patch.c0ed4d9b9504@nixpkgs.nixlore.dev>
In-Reply-To: <417806@nixpkgs.nixlore.dev>
References: <417806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417806/commits/c0ed4d9b95047991357c74b864e781b443d131fd
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/gramps-web-api/default.nix | 176 ++++++++++++++++++
 .../gramps-web-api/instance-path.patch        |  15 ++
 .../remove-zip-timestamp-strictness.patch     |  13 ++
 pkgs/top-level/python-packages.nix            |   2 +
 4 files changed, 206 insertions(+)
 create mode 100644 pkgs/development/python-modules/gramps-web-api/default.nix
 create mode 100644 pkgs/development/python-modules/gramps-web-api/instance-path.patch
 create mode 100644 pkgs/development/python-modules/gramps-web-api/remove-zip-timestamp-strictness.patch

diff --git a/pkgs/development/python-modules/gramps-web-api/default.nix b/pkgs/development/python-modules/gramps-web-api/default.nix
new file mode 100644
index 000000000000..c23caeb35c54
--- /dev/null
+++ b/pkgs/development/python-modules/gramps-web-api/default.nix
@@ -0,0 +1,176 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  setuptools,
+  setuptools-scm,
+
+  # TODO: remove
+  gobject-introspection,
+  gtk3,
+  wrapGAppsHook3,
+
+  alembic,
+  bleach,
+  boto3,
+  celery,
+  click,
+  ffmpeg-python,
+  flask,
+  flask-caching,
+  flask-compress,
+  flask-cors,
+  flask-jwt-extended,
+  flask-limiter,
+  flask-sqlalchemy,
+  gramps,
+  gramps-ql,
+  jsonschema,
+  marshmallow,
+  object-ql,
+  orjson,
+  pdf2image,
+  pillow,
+  pygobject3,
+  pytesseract,
+  sifts,
+  sqlalchemy,
+  unidecode,
+  waitress,
+  webargs,
+
+  accelerate,
+  openai,
+  sentence-transformers,
+
+  pytestCheckHook,
+  pyyaml,
+  writableTmpDirAsHomeHook,
+}:
+
+buildPythonPackage rec {
+  pname = "gramps-web-api";
+  version = "3.2.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "gramps-project";
+    repo = "gramps-web-api";
+    tag = "v${version}";
+    hash = "sha256-T7Gl0kjC3P7xRd79Unb3GgKJp2Cw2WlvbMwieN5TJts=";
+  };
+
+  patches = [
+    # fixes TestMediaArchiv::test_create_archive which tries to use an example
+    # zip file from the nix store (which has non-zip compatible timestamps)
+    ./remove-zip-timestamp-strictness.patch
+
+    # unsure if this is really needed, but seems to work
+    ./instance-path.patch
+  ];
+
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
+
+  # TODO: don't have to specify again
+  nativeBuildInputs = [
+    gobject-introspection
+    gtk3
+    wrapGAppsHook3
+  ];
+
+  pythonRelaxDeps = [ "boto3" ];
+
+  dependencies = [
+    alembic
+    bleach
+    boto3
+    celery
+    click
+    ffmpeg-python
+    flask
+    flask-caching
+    flask-compress
+    flask-cors
+    flask-jwt-extended
+    flask-limiter
+    flask-sqlalchemy
+    gramps
+    gramps-ql
+    jsonschema
+    marshmallow
+    object-ql
+    orjson
+    pdf2image
+    pillow
+    pygobject3
+    pytesseract
+    sifts
+    sqlalchemy
+    unidecode
+    waitress
+    webargs
+
+    # TODO: NEEDED HERE OR NOT?
+    accelerate
+    openai
+    sentence-transformers
+
+  ] ++ bleach.optional-dependencies.css;
+
+  optional-dependencies = {
+    ai = [
+      accelerate
+      openai
+      sentence-transformers
+    ];
+  };
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pyyaml
+    writableTmpDirAsHomeHook
+  ];
+
+  preCheck = ''
+    # don't try to download a semantic search model from the internet during testing
+    substituteInPlace "tests/test_endpoints/__init__.py" \
+      --replace-fail '"paraphrase-albert-small-v2"' '""'
+  '';
+
+  disabledTestPaths = [
+    # mock_s3 is not found in moto 5.0.0+
+    "tests/test_s3.py"
+    "tests/test_endpoints/test_s3.py"
+
+    # Requires a semantic search model be present
+    "tests/test_endpoints/test_chat.py"
+  ];
+
+  disabledTests = [
+    # network access needed
+    "test_get_faces"
+    "test_get_faces_requires_token"
+
+    # the test wants to load some fonts
+    "test_get_ocr"
+
+    # pytest-celery is not packaged in nixpkgs
+    "test_task_noauth"
+    "test_task_nonexistant"
+  ];
+
+  pythonImportsCheck = [
+    "gramps_webapi"
+  ];
+
+  meta = {
+    description = "RESTful web API for Gramps - backend of Gramps Web";
+    homepage = "https://github.com/gramps-project/gramps-web-api";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [ tomasajt ];
+  };
+}
diff --git a/pkgs/development/python-modules/gramps-web-api/instance-path.patch b/pkgs/development/python-modules/gramps-web-api/instance-path.patch
new file mode 100644
index 000000000000..5f2ac1d68914
--- /dev/null
+++ b/pkgs/development/python-modules/gramps-web-api/instance-path.patch
@@ -0,0 +1,15 @@
+diff --git a/gramps_webapi/app.py b/gramps_webapi/app.py
+index 2debc8d..50c6415 100644
+--- a/gramps_webapi/app.py
++++ b/gramps_webapi/app.py
+@@ -78,7 +78,9 @@ def deprecated_config_from_env(app):
+ 
+ def create_app(config: Optional[Dict[str, Any]] = None):
+     """Flask application factory."""
+-    app = Flask(__name__)
++
++    instance_path = os.getenv("GRAMPS_FLASK_INSTANCE_PATH")
++    app = Flask(__name__, instance_path=instance_path, instance_relative_config=True)
+ 
+     app.logger.setLevel(logging.INFO)
+ 
diff --git a/pkgs/development/python-modules/gramps-web-api/remove-zip-timestamp-strictness.patch b/pkgs/development/python-modules/gramps-web-api/remove-zip-timestamp-strictness.patch
new file mode 100644
index 000000000000..c4c489928d34
--- /dev/null
+++ b/pkgs/development/python-modules/gramps-web-api/remove-zip-timestamp-strictness.patch
@@ -0,0 +1,13 @@
+diff --git a/gramps_webapi/api/media.py b/gramps_webapi/api/media.py
+index aacf8f8..dfbc8b9 100644
+--- a/gramps_webapi/api/media.py
++++ b/gramps_webapi/api/media.py
+@@ -173,7 +173,7 @@ class MediaHandlerLocal(MediaHandlerBase):
+         paths_seen = set()
+         if progress_cb:
+             total = db_handle.get_number_of_media()
+-        with zipfile.ZipFile(zip_filename, "w") as zip_file:
++        with zipfile.ZipFile(zip_filename, "w", strict_timestamps=False) as zip_file:
+             for i, obj in enumerate(db_handle.iter_media()):
+                 if progress_cb:
+                     progress_cb(current=i, total=total)
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index af8bc3878d0d..1d90503f64ac 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6195,6 +6195,8 @@ self: super: with self; {
 
   gramps-ql = callPackage ../development/python-modules/gramps-ql { };
 
+  gramps-web-api = callPackage ../development/python-modules/gramps-web-api { };
+
   grandalf = callPackage ../development/python-modules/grandalf { };
 
   granian = callPackage ../development/python-modules/granian { };
