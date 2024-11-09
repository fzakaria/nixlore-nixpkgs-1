From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 32/34] archivebox: 0.7.2 -> 0.8.6rc3
Date: Sat, 09 Nov 2024 20:02:39 +0000
Message-ID: <354836.patch.cfa0472dae1c@nixpkgs.nixlore.dev>
In-Reply-To: <354836@nixpkgs.nixlore.dev>
References: <354836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354836/commits/cfa0472dae1cf06a44c343f688fb83648a23842b
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/archivebox/package.nix | 220 +++++++++++++++++--------
 1 file changed, 151 insertions(+), 69 deletions(-)

diff --git a/pkgs/by-name/ar/archivebox/package.nix b/pkgs/by-name/ar/archivebox/package.nix
index 13513a95e027..5db60abe1494 100644
--- a/pkgs/by-name/ar/archivebox/package.nix
+++ b/pkgs/by-name/ar/archivebox/package.nix
@@ -3,7 +3,6 @@
   stdenv,
   python3,
   fetchFromGitHub,
-  fetchPypi,
   curl,
   wget,
   git,
@@ -17,95 +16,178 @@
 let
   python = python3.override {
     self = python;
-    packageOverrides = self: super: {
-      django = super.django_3.overridePythonAttrs (old: rec {
-        version = "3.1.14";
-        src = old.src.override {
-          inherit version;
-          hash = "sha256-cqSloTaiFMOc8BbM3Wtp4qoIx0ecZtk/OpteS7nYo0c=";
-        };
-        meta = old.meta // {
-          knownVulnerabilities = [
-            "CVE-2021-45115"
-            "CVE-2021-45116"
-            "CVE-2021-45452"
-            "CVE-2022-23833"
-            "CVE-2022-22818"
-            "CVE-2022-28347"
-            "CVE-2022-28346"
-          ];
-        };
-        dependencies =
-          (old.dependencies or [ ])
-          ++ (lib.optionals (python.pythonAtLeast "3.12") [ python.pkgs.distutils ]);
+    packageOverrides = _: super: {
+      django = super.django_5;
+      django-extensions = super.django-extensions.overridePythonAttrs {
+        # Django 5.1 compat issues
+        # https://github.com/django-extensions/django-extensions/issues/1885
+        doCheck = false;
+      };
+      bx-django-utils = super.bx-django-utils.overridePythonAttrs {
+        # Upstream has test cases for django 5.0 and 4.2 for these tests, but not 5.1, so they have to be disabled here.
+        # Note that this isn't a direct dependency, but a dependency chain.
+        # archivebox <- django-huey-monitor <- manage-django-project <- django-tools <- bx-django-utils
+        disabledTests = [
+          "test_index_page"
+          "test_basic"
+          "test_assert_html_response_snapshot"
+        ];
+      };
+      manage-django-project = super.manage-django-project.overridePythonAttrs (old: {
+        # Same reason and dependency chain as above, no Django 5.1 test snapshots so this test fails.
+        disabledTests = (old.disabledTests or [ ]) ++ [
+          "test_help"
+        ];
       });
-      django-extensions = super.django-extensions.overridePythonAttrs (old: rec {
-        version = "3.1.5";
+      django-taggit = super.django-taggit.overridePythonAttrs rec {
+        version = "6.1.0";
         src = fetchFromGitHub {
-          inherit version;
-          owner = "django-extensions";
-          repo = "django-extensions";
-          rev = "e43f383dae3a35237e42f6acfe1207a8e7e7bdf5";
-          hash = "sha256-NAMa78KhAuoJfp0Cb0Codz84sRfRQ1JhSLNYRI4GBPM=";
+          owner = "jazzband";
+          repo = "django-taggit";
+          rev = "refs/tags/${version}";
+          hash = "sha256-QLJhO517VONuf+8rrpZ6SXMP/WWymOIKfd4eyviwCsU=";
         };
-        patches = [ ];
-        postPatch = null;
-
-        # possibly a real issue, but that version is not supported anymore
-        doCheck = false;
-      });
+      };
     };
   };
 in
 
 python.pkgs.buildPythonApplication rec {
   pname = "archivebox";
-  version = "0.7.2";
+  version = "0.8.6rc3";
   pyproject = true;
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-hdBUEX2tOWN2b11w6aG3x7MP7KQTj4Rwc2w8XvABGf4=";
+  src = fetchFromGitHub {
+    owner = "ArchiveBox";
+    repo = "ArchiveBox";
+    # TODO: Go back to tag when available
+    # rev = "refs/tags/v${version}";
+    rev = "b74b0d23b46834eb4310fd4efa71db2c02900314";
+    hash = "sha256-6B/or/8VM4F65m+OhKuFWPCulTBAkz2Et8nwzxTLr5M=";
   };
 
   build-system = with python.pkgs; [
     pdm-backend
+    hatchling
+    uv
   ];
 
-  dependencies = with python.pkgs; [
-    croniter
-    dateparser
-    django
-    django-extensions
-    ipython
-    mypy-extensions
-    python-crontab
-    requests
-    w3lib
-    yt-dlp
-  ];
-  makeWrapperArgs =
+  env = {
+    UV_NO_CACHE = "1";
+    UV_PYTHON_DOWNLOADS = "never";
+    UV_PYTHON = python.interpreter;
+    UV_NO_BUILD_ISOLATION = "1";
+  };
+
+  buildPhase = ''
+    runHook preBuild
+
+    uv build --offline --wheel --all
+
+    runHook postBuild
+  '';
+
+  dontCheckRuntimeDeps = true;
+
+  # Dependencies are ordered the same way that upstream does in their pyproject.toml
+  # So that it is easier to tell if dependencies are added/removed
+  dependencies =
+    with python.pkgs;
     [
-      "--set USE_NODE True" # used through dependencies, not needed explicitly
-      "--set READABILITY_BINARY ${lib.meta.getExe readability-extractor}"
-      "--set MERCURY_BINARY ${lib.meta.getExe postlight-parser}"
-      "--set CURL_BINARY ${lib.meta.getExe curl}"
-      "--set RIPGREP_BINARY ${lib.meta.getExe ripgrep}"
-      "--set WGET_BINARY ${lib.meta.getExe wget}"
-      "--set GIT_BINARY ${lib.meta.getExe git}"
-      "--set YOUTUBEDL_BINARY ${lib.meta.getExe python.pkgs.yt-dlp}"
-      "--set SINGLEFILE_BINARY ${lib.meta.getExe single-file-cli}"
+      # Django Libraries
+      django
+      channels
+      daphne
+      # Tests do not pass in the Nix build environment, so disable them.
+      # It still works properly
+      (django-ninja.overridePythonAttrs { doCheck = false; })
+      django-extensions
+      django-huey
+      django-huey-monitor
+      django-signal-webhooks
+      django-admin-data-views
+      django-object-actions
+      django-charid-field
+      django-taggit
+
+      # State Management
+      pluggy
+      python-statemachine
+
+      # CLI/Logging
+      click
+      rich
+      rich-click
+      ipython
+
+      # Host OS/System
+      abx-pkg
+      supervisor
+      psutil
+      platformdirs
+      py-machineid
+      atomicwrites
+      python-crontab
+      croniter
+
+      # Base Types
+      pydantic
+      pydantic-settings
+      python-benedict
+      ulid-py
+      typeid-python
+      base32-crockford
+      blake3
+
+      # Static Typing
+      mypy-extensions
+      django-stubs
+
+      # API Clients
+      requests
+      sonic-client
+      pocket
+
+      # Parsers
+      feedparser
+      dateparser
+      tzdata
+      w3lib
     ]
-    ++ (
+    ++ lib.flatten (lib.attrValues python.pkgs.python-benedict.optional-dependencies);
+
+  optional-dependencies = {
+    ldap = with python.pkgs; [
+      python-ldap
+      django-auth-ldap
+    ];
+    debug = with python.pkgs; [
+      django-debug-toolbar
+      djdt-flamegraph
+      ipdb
+      requests-tracker
+      django-autotyping
+    ];
+  };
+
+
+  makeWrapperArgs = [
+    "--set USE_NODE True" # used through dependencies, not needed explicitly
+    "--set READABILITY_BINARY ${lib.getExe readability-extractor}"
+    "--set MERCURY_BINARY ${lib.getExe postlight-parser}"
+    "--set CURL_BINARY ${lib.getExe curl}"
+    "--set RIPGREP_BINARY ${lib.getExe ripgrep}"
+    "--set WGET_BINARY ${lib.getExe wget}"
+    "--set GIT_BINARY ${lib.getExe git}"
+    "--set YOUTUBEDL_BINARY ${lib.getExe python.pkgs.yt-dlp}"
+    "--set SINGLEFILE_BINARY ${lib.getExe single-file-cli}"
+    (
       if (lib.meta.availableOn stdenv.hostPlatform chromium) then
-        [
-          "--set CHROME_BINARY ${chromium}/bin/chromium-browser"
-        ]
+        "--set CHROME_BINARY ${lib.getExe chromium}"
       else
-        [
-          "--set-default USE_CHROME False"
-        ]
-    );
+        "--set-default USE_CHROME False"
+    )
+  ];
 
   meta = with lib; {
     description = "Open source self-hosted web archiving";
