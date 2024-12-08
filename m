From: "countingbeeps" <gamedungeon@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] mobsf: init at 4.3.0
Date: Sun, 08 Dec 2024 01:58:34 +0000
Message-ID: <363017.patch.c0a49bd79048@nixpkgs.nixlore.dev>
In-Reply-To: <363017@nixpkgs.nixlore.dev>
References: <363017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363017/commits/c0a49bd790481aa79ace2e8f60f40d35105e690d
X-GitHub-Login: GameDungeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../mo/mobsf/disable_jadx_downloader.patch    |  21 +++
 pkgs/by-name/mo/mobsf/fix_copy_perms.patch    |  32 ++++
 pkgs/by-name/mo/mobsf/handle_migrations.patch |  68 ++++++++
 pkgs/by-name/mo/mobsf/package.nix             | 150 ++++++++++++++++++
 pkgs/by-name/mo/mobsf/use_home_env_var.patch  |  23 +++
 5 files changed, 294 insertions(+)
 create mode 100644 pkgs/by-name/mo/mobsf/disable_jadx_downloader.patch
 create mode 100644 pkgs/by-name/mo/mobsf/fix_copy_perms.patch
 create mode 100644 pkgs/by-name/mo/mobsf/handle_migrations.patch
 create mode 100644 pkgs/by-name/mo/mobsf/package.nix
 create mode 100644 pkgs/by-name/mo/mobsf/use_home_env_var.patch

diff --git a/pkgs/by-name/mo/mobsf/disable_jadx_downloader.patch b/pkgs/by-name/mo/mobsf/disable_jadx_downloader.patch
new file mode 100644
index 000000000000..2e533a57bd0a
--- /dev/null
+++ b/pkgs/by-name/mo/mobsf/disable_jadx_downloader.patch
@@ -0,0 +1,21 @@
+From bde7f7a95f26163ac56895e6c7dbba199bb37b16 Mon Sep 17 00:00:00 2001
+From: countingbeeps <gamedungeon@protonmail.com>
+Date: Thu, 28 Nov 2024 12:49:22 -0600
+Subject: [PATCH] disable jadx installer
+
+---
+ mobsf/MobSF/tools_download.py | 1 +
+ 1 file changed, 1 insertion(+)
+
+diff --git a/mobsf/MobSF/tools_download.py b/mobsf/MobSF/tools_download.py
+index 203994467..7e414c67c 100644
+--- a/mobsf/MobSF/tools_download.py
++++ b/mobsf/MobSF/tools_download.py
+@@ -59,6 +59,7 @@ def download_file(url, file_path):
+ 
+ def install_jadx(mobsf_home, version='1.5.0'):
+     """Install JADX dynamically."""
++    return
+     try:
+         url = ('https://github.com/skylot/jadx/releases/download/'
+                f'v{version}/jadx-{version}.zip')
diff --git a/pkgs/by-name/mo/mobsf/fix_copy_perms.patch b/pkgs/by-name/mo/mobsf/fix_copy_perms.patch
new file mode 100644
index 000000000000..b18b36eafa66
--- /dev/null
+++ b/pkgs/by-name/mo/mobsf/fix_copy_perms.patch
@@ -0,0 +1,32 @@
+From ad8c2cecee6c72923dd633fd5d5806beacbf5aef Mon Sep 17 00:00:00 2001
+From: countingbeeps <gamedungeon@protonmail.com>
+Date: Thu, 28 Nov 2024 12:14:19 -0600
+Subject: [PATCH] fix copy perms
+
+---
+ mobsf/MobSF/init.py | 4 ++++
+ 1 file changed, 4 insertions(+)
+
+diff --git a/mobsf/MobSF/init.py b/mobsf/MobSF/init.py
+index dc9c287f2..db2409218 100644
+--- a/mobsf/MobSF/init.py
++++ b/mobsf/MobSF/init.py
+@@ -4,6 +4,7 @@
+ import random
+ import subprocess
+ import sys
++from stat import S_IWUSR, S_IREAD
+ import shutil
+ import threading
+ from hashlib import sha256
+@@ -152,6 +153,9 @@ def get_mobsf_home(use_home, base_dir):
+             src = Path(base_dir) / 'signatures'
+             try:
+                 shutil.copytree(src, sig_dir, dirs_exist_ok=True)
++                os.chmod(sig_dir, 0o755)
++                for file in sig_dir.iterdir():
++                    os.chmod(file, 0o755)
+             except Exception:
+                 pass
+         return mobsf_home.as_posix()
+
diff --git a/pkgs/by-name/mo/mobsf/handle_migrations.patch b/pkgs/by-name/mo/mobsf/handle_migrations.patch
new file mode 100644
index 000000000000..3a88ba5662fc
--- /dev/null
+++ b/pkgs/by-name/mo/mobsf/handle_migrations.patch
@@ -0,0 +1,68 @@
+From 946ef3aed467626783f9ba3d2794a685208b0793 Mon Sep 17 00:00:00 2001
+From: countingbeeps <gamedungeon@protonmail.com>
+Date: Thu, 28 Nov 2024 12:05:10 -0600
+Subject: [PATCH] handle migrations
+
+---
+ mobsf/MobSF/init.py |  2 +-
+ mobsf/__main__.py   | 26 +++++++++++++++++---------
+ 2 files changed, 18 insertions(+), 10 deletions(-)
+
+diff --git a/mobsf/MobSF/init.py b/mobsf/MobSF/init.py
+index 14b6d8abde..dc9c287f29 100644
+--- a/mobsf/MobSF/init.py
++++ b/mobsf/MobSF/init.py
+@@ -45,7 +45,7 @@ def first_run(secret_file, base_dir, mobsf_home):
+         except IOError:
+             raise Exception('Secret file generation failed' % secret_file)
+         # Run Once
+-        make_migrations(base_dir)
++        #make_migrations(base_dir)
+         migrate(base_dir)
+         # Install JADX
+         thread = threading.Thread(
+diff --git a/mobsf/__main__.py b/mobsf/__main__.py
+index 6f93abfaa4..e3f20bfb30 100644
+--- a/mobsf/__main__.py
++++ b/mobsf/__main__.py
+@@ -5,23 +5,31 @@
+ from django.core.management import execute_from_command_line
+ from django.db import connection
+ 
+-
+ os.environ.setdefault('DJANGO_SETTINGS_MODULE', 'mobsf.MobSF.settings')
+-
++os.environ.setdefault('DJANGO_SUPERUSER_PASSWORD', 'mobsf')
+ 
+ def db():
++    # execute_from_command_line([
++    #     '',
++    #     'makemigrations',
++    # ])
++    # execute_from_command_line([
++    #     '',
++    #     'makemigrations',
++    #     'StaticAnalyzer',
++    # ])
+     execute_from_command_line([
+         '',
+-        'makemigrations',
+-    ])
+-    execute_from_command_line([
+-        '',
+-        'makemigrations',
+-        'StaticAnalyzer',
++        'migrate',
+     ])
+     execute_from_command_line([
+         '',
+-        'migrate',
++        'createsuperuser',
++        '--noinput',
++        '--username',
++        'mobsf',
++        '--email',
++        ''
+     ])
+     execute_from_command_line([
+         '',
diff --git a/pkgs/by-name/mo/mobsf/package.nix b/pkgs/by-name/mo/mobsf/package.nix
new file mode 100644
index 000000000000..bbdb81f67951
--- /dev/null
+++ b/pkgs/by-name/mo/mobsf/package.nix
@@ -0,0 +1,150 @@
+{
+  lib,
+  fetchFromGitHub,
+  fetchPypi,
+  rustPlatform,
+  python3,
+
+  apkid,
+  wkhtmltopdf,
+  bundletool,
+  jadx,
+  jdk,
+}:
+let
+  python = python3.override {
+    self = python;
+    packageOverrides = self: super: {
+      bcrypt = super.bcrypt.overridePythonAttrs (old: rec {
+        version = "4.0.1";
+        pname = "bcrypt";
+        src = fetchPypi {
+          inherit pname version;
+          hash = "sha256-J9N1kDrIJhz+QEf2cJ0W99GNObHskqr3KvmJVSplDr0=";
+        };
+
+        cargoRoot = "src/_bcrypt";
+        cargoDeps = rustPlatform.fetchCargoVendor {
+          inherit src;
+          sourceRoot = "${pname}-${version}/${cargoRoot}";
+          name = "${pname}-${version}";
+          hash = "sha256-8PyCgh/rUO8uynzGdgylAsb5k55dP9fCnf40UOTCR/M=";
+        };
+      });
+
+      tzdata = super.tzdata.overridePythonAttrs (old: rec {
+        pname = "tzdata";
+        version = "2023.4";
+
+        src = fetchPypi {
+          inherit pname version;
+          hash = "sha256-3VTJTylHZVIsdzmWSbT+/ZVSJHmmZKDOyH9BvrxhSMk=";
+        };
+      });
+    };
+  };
+in
+python.pkgs.buildPythonApplication rec {
+  pname = "mobsf";
+  version = "4.3.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "MobSF";
+    repo = "Mobile-Security-Framework-MobSF";
+    tag = "v${version}";
+    hash = "sha256-HWC9Z9BsKfMz2n1M6O8q6duUh2ZM3+dhRwne46yI0b0=";
+    fetchSubmodules = true;
+  };
+
+  patches = [
+    ./use_home_env_var.patch
+    ./handle_migrations.patch
+    ./fix_copy_perms.patch
+    ./disable_jadx_downloader.patch
+  ];
+
+  build-system = [ python.pkgs.poetry-core ];
+
+  dependencies = with python.pkgs; [
+    jdk
+
+    wkhtmltopdf
+
+    # Python Deps
+    apkid
+    apksigtool
+    arpy
+    bcrypt
+    biplist
+    beautifulsoup4
+    colorlog
+    defusedxml
+    distro
+    django
+    django-ratelimit
+    django-q2
+    frida-python
+    google-play-scraper
+    gunicorn
+    http-tools
+    ip2location
+    libsast
+    lief
+    lxml
+    macholib
+    openstep-parser
+    paramiko
+    pdfkit
+    psutil
+    psycopg2-binary
+    python3-saml
+    requests
+    rsa
+    shelljob
+    six
+    svgutils
+    tldextract
+    tzdata
+    whitenoise
+    pyopenssl
+  ];
+
+  # Remove the beautifulsoup4 dummy package requirement
+  pythonRemoveDeps = [ "bs4" ];
+
+  pythonRelaxDeps = [
+    "lief"
+    "defusedxml"
+  ];
+
+  makeWrapperArgs = [
+    "--set MOBSF_JADX_BINARY ${lib.getExe' jadx "jadx"}"
+    "--set MOBSF_BUNDLE_TOOL ${lib.getExe bundletool}"
+    "--set MOBSF_DISABLE_AUTHENTICATION 1"
+  ];
+
+  postInstall = ''
+    # For some reason it bases a bunch of download scripts we don't want
+    # running off of if the secret key is set. This secret key will be reset the
+    # first time mobsf is run on a system after build
+    export MOBSF_SECRET_KEY="DUMMY"
+    export MOBSF_USE_HOME="0"
+    export MOBSF_DISABLE_AUTHENTICATION="1"
+
+
+    python manage.py makemigrations
+    python manage.py makemigrations StaticAnalyzer
+
+    rm -rf mobsf/StaticAnalyzer/migrations/__pycache__
+    install -Dm755 mobsf/StaticAnalyzer/migrations/* -t $out/${python.sitePackages}/mobsf/StaticAnalyzer/migrations
+  '';
+
+  meta = {
+    description = "Security research platform for mobile applications in Android, iOS and Windows Mobile";
+    changelog = "https://github.com/MobSF/Mobile-Security-Framework-MobSF/releases/tag/v${version}";
+    license = lib.licenses.gpl3Only;
+    homepage = "https://github.com/MobSF/Mobile-Security-Framework-MobSF";
+    maintainers = with lib.maintainers; [ gamedungeon ];
+  };
+}
diff --git a/pkgs/by-name/mo/mobsf/use_home_env_var.patch b/pkgs/by-name/mo/mobsf/use_home_env_var.patch
new file mode 100644
index 000000000000..632c53cc9d3a
--- /dev/null
+++ b/pkgs/by-name/mo/mobsf/use_home_env_var.patch
@@ -0,0 +1,23 @@
+From 06c162dee37f6b1e5522f4ff45664cc6cfe5d0ce Mon Sep 17 00:00:00 2001
+From: GameDungeon <60719255+CountingBeeps@users.noreply.github.com>
+Date: Wed, 27 Nov 2024 22:35:39 -0600
+Subject: [PATCH] Control USE_HOME with Env Var
+
+---
+ mobsf/MobSF/settings.py | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/mobsf/MobSF/settings.py b/mobsf/MobSF/settings.py
+index e2df63800..9e111e65a 100644
+--- a/mobsf/MobSF/settings.py
++++ b/mobsf/MobSF/settings.py
+@@ -21,7 +21,7 @@
+ #       MOBSF CONFIGURATION
+ # !!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
+ BANNER, VERSION, MOBSF_VER = get_mobsf_version()
+-USE_HOME = True
++USE_HOME = os.getenv("MOBSF_USE_HOME", "1") == "1"
+ # True : All Uploads/Downloads will be stored in user's home directory
+ # False : All Uploads/Downloads will be stored under MobSF root directory
+ 
+
