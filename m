From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] treewide: checkInputs -> nativeCheckInputs
Date: Mon, 09 Jun 2025 01:17:48 +0000
Message-ID: <415151.patch.bbfc8aa01a6f@nixpkgs.nixlore.dev>
In-Reply-To: <415151@nixpkgs.nixlore.dev>
References: <415151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415151/commits/bbfc8aa01a6f7aec9ef7b65deed6817b54c3ca46
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Candidates made with

    rg '(buildPythonPackage|buildPythonApplication)' -l | xargs grep nativeCheckInputs -L | xargs sd -F ' checkInputs =' ' nativeCheckInputs ='

Then I checked evaluation. Pr is draft while i use a different host for nixpkgs-review
---
 pkgs/applications/misc/electrum/grs.nix                         | 2 +-
 pkgs/applications/networking/gns3/gui.nix                       | 2 +-
 pkgs/applications/networking/gns3/server.nix                    | 2 +-
 .../window-managers/i3/bumblebee-status/default.nix             | 2 +-
 pkgs/by-name/do/dooit/package.nix                               | 2 +-
 pkgs/by-name/ed/eduvpn-client/package.nix                       | 2 +-
 pkgs/by-name/gt/gtimelog/package.nix                            | 2 +-
 pkgs/by-name/le/lesscpy/package.nix                             | 2 +-
 pkgs/by-name/ni/nix-heuristic-gc/package.nix                    | 2 +-
 pkgs/by-name/on/oncall/package.nix                              | 2 +-
 pkgs/by-name/op/open-fprintd/package.nix                        | 2 +-
 pkgs/by-name/ri/rivalcfg/package.nix                            | 2 +-
 pkgs/by-name/te/tesh/package.nix                                | 2 +-
 pkgs/by-name/ye/yewtube/package.nix                             | 2 +-
 pkgs/development/python-modules/appnope/default.nix             | 2 +-
 pkgs/development/python-modules/arpy/default.nix                | 2 +-
 pkgs/development/python-modules/autograd-gamma/default.nix      | 2 +-
 pkgs/development/python-modules/bson/default.nix                | 2 +-
 pkgs/development/python-modules/calmjs-types/default.nix        | 2 +-
 pkgs/development/python-modules/calmjs/default.nix              | 2 +-
 pkgs/development/python-modules/celery-singleton/default.nix    | 2 +-
 pkgs/development/python-modules/django-app-helper/default.nix   | 2 +-
 pkgs/development/python-modules/django-cachalot/default.nix     | 2 +-
 pkgs/development/python-modules/django-ckeditor/default.nix     | 2 +-
 pkgs/development/python-modules/django-filer/default.nix        | 2 +-
 pkgs/development/python-modules/django-fsm/default.nix          | 2 +-
 .../python-modules/django-login-required-middleware/default.nix | 2 +-
 pkgs/development/python-modules/django-sekizai/default.nix      | 2 +-
 pkgs/development/python-modules/django-tinymce/default.nix      | 2 +-
 pkgs/development/python-modules/djangocms-alias/default.nix     | 2 +-
 .../python-modules/djangorestframework-csv/default.nix          | 2 +-
 .../python-modules/djangorestframework-jsonp/default.nix        | 2 +-
 pkgs/development/python-modules/draftjs-exporter/default.nix    | 2 +-
 pkgs/development/python-modules/flask-babel/default.nix         | 2 +-
 pkgs/development/python-modules/gassist-text/default.nix        | 2 +-
 pkgs/development/python-modules/gst-python/default.nix          | 2 +-
 pkgs/development/python-modules/hist/default.nix                | 2 +-
 pkgs/development/python-modules/histoprint/default.nix          | 2 +-
 pkgs/development/python-modules/interface-meta/default.nix      | 2 +-
 pkgs/development/python-modules/ipyxact/default.nix             | 2 +-
 pkgs/development/python-modules/irisclient/default.nix          | 2 +-
 pkgs/development/python-modules/iwlib/default.nix               | 2 +-
 .../python-modules/json-stream-rs-tokenizer/default.nix         | 2 +-
 .../python-modules/jupyter-server-fileid/default.nix            | 2 +-
 pkgs/development/python-modules/kneed/default.nix               | 2 +-
 pkgs/development/python-modules/leidenalg/default.nix           | 2 +-
 pkgs/development/python-modules/linode-metadata/default.nix     | 2 +-
 pkgs/development/python-modules/maison/default.nix              | 2 +-
 pkgs/development/python-modules/merkletools/default.nix         | 2 +-
 pkgs/development/python-modules/music-tag/default.nix           | 2 +-
 pkgs/development/python-modules/netbox-reorder-rack/default.nix | 2 +-
 pkgs/development/python-modules/okta/default.nix                | 2 +-
 pkgs/development/python-modules/parameterized/default.nix       | 2 +-
 pkgs/development/python-modules/pathspec/default.nix            | 2 +-
 pkgs/development/python-modules/paver/default.nix               | 2 +-
 pkgs/development/python-modules/permissionedforms/default.nix   | 2 +-
 pkgs/development/python-modules/pyTelegramBotAPI/default.nix    | 2 +-
 pkgs/development/python-modules/pyperscan/default.nix           | 2 +-
 pkgs/development/python-modules/pyquery/default.nix             | 2 +-
 pkgs/development/python-modules/qasync/default.nix              | 2 +-
 .../development/python-modules/range-typed-integers/default.nix | 2 +-
 pkgs/development/python-modules/screed/default.nix              | 2 +-
 pkgs/development/python-modules/taskw-ng/default.nix            | 2 +-
 pkgs/development/python-modules/telepath/default.nix            | 2 +-
 pkgs/development/python-modules/throttler/default.nix           | 2 +-
 pkgs/development/python-modules/tlv8/default.nix                | 2 +-
 pkgs/development/python-modules/uhi/default.nix                 | 2 +-
 pkgs/development/python-modules/volvooncall/default.nix         | 2 +-
 pkgs/development/python-modules/yubico/default.nix              | 2 +-
 pkgs/servers/mail/mailman/package.nix                           | 2 +-
 pkgs/tools/virtualization/mkosi/default.nix                     | 2 +-
 71 files changed, 71 insertions(+), 71 deletions(-)

diff --git a/pkgs/applications/misc/electrum/grs.nix b/pkgs/applications/misc/electrum/grs.nix
index 14a25f70836e..f4cb1ea433bb 100644
--- a/pkgs/applications/misc/electrum/grs.nix
+++ b/pkgs/applications/misc/electrum/grs.nix
@@ -80,7 +80,7 @@ python3.pkgs.buildPythonApplication {
       qdarkstyle
     ];
 
-  checkInputs =
+  nativeCheckInputs =
     with python3.pkgs;
     lib.optionals enableQt [
       pyqt6
diff --git a/pkgs/applications/networking/gns3/gui.nix b/pkgs/applications/networking/gns3/gui.nix
index f1f14ad917d0..4d33e2700405 100644
--- a/pkgs/applications/networking/gns3/gui.nix
+++ b/pkgs/applications/networking/gns3/gui.nix
@@ -55,7 +55,7 @@ python3Packages.buildPythonApplication rec {
 
   doCheck = true;
 
-  checkInputs = with python3Packages; [ pytestCheckHook ];
+  nativeCheckInputs = with python3Packages; [ pytestCheckHook ];
 
   preCheck = ''
     export HOME=$(mktemp -d)
diff --git a/pkgs/applications/networking/gns3/server.nix b/pkgs/applications/networking/gns3/server.nix
index ba36823fb938..815e0616ee7b 100644
--- a/pkgs/applications/networking/gns3/server.nix
+++ b/pkgs/applications/networking/gns3/server.nix
@@ -72,7 +72,7 @@ python3Packages.buildPythonApplication {
     export HOME=$(mktemp -d)
   '';
 
-  checkInputs = with python3Packages; [
+  nativeCheckInputs = with python3Packages; [
     pytest-aiohttp
     pytest-rerunfailures
     pytestCheckHook
diff --git a/pkgs/applications/window-managers/i3/bumblebee-status/default.nix b/pkgs/applications/window-managers/i3/bumblebee-status/default.nix
index c847a8a8f313..eb2a8cfc9f16 100644
--- a/pkgs/applications/window-managers/i3/bumblebee-status/default.nix
+++ b/pkgs/applications/window-managers/i3/bumblebee-status/default.nix
@@ -42,7 +42,7 @@ python3.pkgs.buildPythonPackage {
   buildInputs = lib.concatMap (p: p.buildInputs or [ ]) selectedPlugins;
   propagatedBuildInputs = lib.concatMap (p: p.propagatedBuildInputs or [ ]) selectedPlugins;
 
-  checkInputs = with python3.pkgs; [
+  nativeCheckInputs = with python3.pkgs; [
     freezegun
     netifaces
     psutil
diff --git a/pkgs/by-name/do/dooit/package.nix b/pkgs/by-name/do/dooit/package.nix
index 361729775ae1..f6ae319f1b65 100644
--- a/pkgs/by-name/do/dooit/package.nix
+++ b/pkgs/by-name/do/dooit/package.nix
@@ -46,7 +46,7 @@ python3.pkgs.buildPythonApplication rec {
     export HOME=$(mktemp -d)
   '';
 
-  checkInputs = with python3.pkgs; [
+  nativeCheckInputs = with python3.pkgs; [
     pytestCheckHook
     faker
   ];
diff --git a/pkgs/by-name/ed/eduvpn-client/package.nix b/pkgs/by-name/ed/eduvpn-client/package.nix
index 447e8a16d169..c73283613638 100644
--- a/pkgs/by-name/ed/eduvpn-client/package.nix
+++ b/pkgs/by-name/ed/eduvpn-client/package.nix
@@ -47,7 +47,7 @@ python3Packages.buildPythonApplication rec {
     ln -s $out/${python3Packages.python.sitePackages}/eduvpn/data/share/ $out/share
   '';
 
-  checkInputs = with python3Packages; [
+  nativeCheckInputs = with python3Packages; [
     pytestCheckHook
   ];
 
diff --git a/pkgs/by-name/gt/gtimelog/package.nix b/pkgs/by-name/gt/gtimelog/package.nix
index 7b6d00f9b5ee..124d0dbad311 100644
--- a/pkgs/by-name/gt/gtimelog/package.nix
+++ b/pkgs/by-name/gt/gtimelog/package.nix
@@ -39,7 +39,7 @@ python3Packages.buildPythonApplication rec {
   propagatedBuildInputs = with python3Packages; [
     pygobject3
   ];
-  checkInputs = with python3Packages; [
+  nativeCheckInputs = with python3Packages; [
     freezegun
   ];
 
diff --git a/pkgs/by-name/le/lesscpy/package.nix b/pkgs/by-name/le/lesscpy/package.nix
index eb3e53b80819..5492e61a89a3 100644
--- a/pkgs/by-name/le/lesscpy/package.nix
+++ b/pkgs/by-name/le/lesscpy/package.nix
@@ -13,7 +13,7 @@ python3Packages.buildPythonApplication rec {
     hash = "sha256-EEXRepj2iGRsp1jf8lTm6cA3RWSOBRoIGwOVw7d8gkw=";
   };
 
-  checkInputs = with python3Packages; [ pytestCheckHook ];
+  nativeCheckInputs = with python3Packages; [ pytestCheckHook ];
   pythonImportsCheck = [ "lesscpy" ];
   propagatedBuildInputs = with python3Packages; [
     ply
diff --git a/pkgs/by-name/ni/nix-heuristic-gc/package.nix b/pkgs/by-name/ni/nix-heuristic-gc/package.nix
index 88cad6addb7a..002d6a2aeb55 100644
--- a/pkgs/by-name/ni/nix-heuristic-gc/package.nix
+++ b/pkgs/by-name/ni/nix-heuristic-gc/package.nix
@@ -32,7 +32,7 @@ python3Packages.buildPythonPackage rec {
     python3Packages.humanfriendly
     python3Packages.rustworkx
   ];
-  checkInputs = [ python3Packages.pytestCheckHook ];
+  nativeCheckInputs = [ python3Packages.pytestCheckHook ];
 
   preCheck = "mv nix_heuristic_gc .nix_heuristic_gc";
 
diff --git a/pkgs/by-name/on/oncall/package.nix b/pkgs/by-name/on/oncall/package.nix
index f2f246aceb85..b5df66bad350 100644
--- a/pkgs/by-name/on/oncall/package.nix
+++ b/pkgs/by-name/on/oncall/package.nix
@@ -63,7 +63,7 @@ python3.pkgs.buildPythonApplication rec {
     cp -r configs db "$out/share/"
   '';
 
-  checkInputs = with python3.pkgs; [
+  nativeCheckInputs = with python3.pkgs; [
     pytestCheckHook
     pytest-mock
   ];
diff --git a/pkgs/by-name/op/open-fprintd/package.nix b/pkgs/by-name/op/open-fprintd/package.nix
index 54de6a6e7457..31573378f1de 100644
--- a/pkgs/by-name/op/open-fprintd/package.nix
+++ b/pkgs/by-name/op/open-fprintd/package.nix
@@ -27,7 +27,7 @@ python3Packages.buildPythonPackage rec {
     pygobject3
   ];
 
-  checkInputs = with python3Packages; [ dbus-python ];
+  nativeCheckInputs = with python3Packages; [ dbus-python ];
 
   postInstall = ''
     install -D -m 644 debian/open-fprintd.service \
diff --git a/pkgs/by-name/ri/rivalcfg/package.nix b/pkgs/by-name/ri/rivalcfg/package.nix
index efdbfe24a680..12c94177bdb8 100644
--- a/pkgs/by-name/ri/rivalcfg/package.nix
+++ b/pkgs/by-name/ri/rivalcfg/package.nix
@@ -20,7 +20,7 @@ python3Packages.buildPythonPackage rec {
     setuptools
   ];
 
-  checkInputs = [ python3Packages.pytest ];
+  nativeCheckInputs = [ python3Packages.pytest ];
   checkPhase = "pytest";
 
   # tests are broken
diff --git a/pkgs/by-name/te/tesh/package.nix b/pkgs/by-name/te/tesh/package.nix
index 0e1ff3a788e3..66e2b3b1e04d 100644
--- a/pkgs/by-name/te/tesh/package.nix
+++ b/pkgs/by-name/te/tesh/package.nix
@@ -16,7 +16,7 @@ python3Packages.buildPythonPackage rec {
     hash = "sha256-GIwg7Cv7tkLu81dmKT65c34eeVnRR5MIYfNwTE7j2Vs=";
   };
 
-  checkInputs = [ python3Packages.pytest ];
+  nativeCheckInputs = [ python3Packages.pytest ];
   nativeBuildInputs = [ python3Packages.poetry-core ];
   propagatedBuildInputs = with python3Packages; [
     click
diff --git a/pkgs/by-name/ye/yewtube/package.nix b/pkgs/by-name/ye/yewtube/package.nix
index 18b3746925ce..2f88ad516be8 100644
--- a/pkgs/by-name/ye/yewtube/package.nix
+++ b/pkgs/by-name/ye/yewtube/package.nix
@@ -30,7 +30,7 @@ python3Packages.buildPythonApplication rec {
     pylast
   ];
 
-  checkInputs = with python3Packages; [
+  nativeCheckInputs = with python3Packages; [
     pytestCheckHook
     dbus-python
     pygobject3
diff --git a/pkgs/development/python-modules/appnope/default.nix b/pkgs/development/python-modules/appnope/default.nix
index 19a9263a0697..354b97b0dacc 100644
--- a/pkgs/development/python-modules/appnope/default.nix
+++ b/pkgs/development/python-modules/appnope/default.nix
@@ -17,7 +17,7 @@ buildPythonPackage rec {
     hash = "sha256-JYzNOPD1ofOrtZK5TTKxbF1ausmczsltR7F1Vwss8Sw=";
   };
 
-  checkInputs = [ pytestCheckHook ];
+  nativeCheckInputs = [ pytestCheckHook ];
 
   meta = {
     description = "Disable App Nap on macOS";
diff --git a/pkgs/development/python-modules/arpy/default.nix b/pkgs/development/python-modules/arpy/default.nix
index bb06aa135b90..de7d3ba05a62 100644
--- a/pkgs/development/python-modules/arpy/default.nix
+++ b/pkgs/development/python-modules/arpy/default.nix
@@ -17,7 +17,7 @@ buildPythonPackage rec {
     hash = "sha256-jD1XJJhcpJymn0CwZ65U06xLKm1JjHffmx/umEO7a5s=";
   };
 
-  checkInputs = [ unittestCheckHook ];
+  nativeCheckInputs = [ unittestCheckHook ];
 
   pythonImportsCheck = [ "arpy" ];
 
diff --git a/pkgs/development/python-modules/autograd-gamma/default.nix b/pkgs/development/python-modules/autograd-gamma/default.nix
index 0e38848d6f7d..4815699982fc 100644
--- a/pkgs/development/python-modules/autograd-gamma/default.nix
+++ b/pkgs/development/python-modules/autograd-gamma/default.nix
@@ -26,7 +26,7 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "autograd_gamma" ];
 
-  checkInputs = [ pytestCheckHook ];
+  nativeCheckInputs = [ pytestCheckHook ];
 
   meta = {
     homepage = "https://github.com/CamDavidsonPilon/autograd-gamma";
diff --git a/pkgs/development/python-modules/bson/default.nix b/pkgs/development/python-modules/bson/default.nix
index 961a1f4d94f4..3c8e9e2cb8a9 100644
--- a/pkgs/development/python-modules/bson/default.nix
+++ b/pkgs/development/python-modules/bson/default.nix
@@ -28,7 +28,7 @@ buildPythonPackage rec {
     six
   ];
 
-  checkInputs = [ pytestCheckHook ];
+  nativeCheckInputs = [ pytestCheckHook ];
 
   pythonImportsCheck = [ "bson" ];
 
diff --git a/pkgs/development/python-modules/calmjs-types/default.nix b/pkgs/development/python-modules/calmjs-types/default.nix
index 906b372572c8..14ad4756a44a 100644
--- a/pkgs/development/python-modules/calmjs-types/default.nix
+++ b/pkgs/development/python-modules/calmjs-types/default.nix
@@ -17,7 +17,7 @@ buildPythonPackage rec {
     extension = "zip";
   };
 
-  checkInputs = [ pytestCheckHook ];
+  nativeCheckInputs = [ pytestCheckHook ];
 
   pythonImportsCheck = [ "calmjs.types" ];
 
diff --git a/pkgs/development/python-modules/calmjs/default.nix b/pkgs/development/python-modules/calmjs/default.nix
index 17471b936443..e9730b0a08d0 100644
--- a/pkgs/development/python-modules/calmjs/default.nix
+++ b/pkgs/development/python-modules/calmjs/default.nix
@@ -28,7 +28,7 @@ buildPythonPackage rec {
     calmjs-types
   ];
 
-  checkInputs = [ pytestCheckHook ];
+  nativeCheckInputs = [ pytestCheckHook ];
 
   disabledTests = [
     # spacing changes in argparse output
diff --git a/pkgs/development/python-modules/celery-singleton/default.nix b/pkgs/development/python-modules/celery-singleton/default.nix
index 3d75770e932a..bfc222c4bba6 100644
--- a/pkgs/development/python-modules/celery-singleton/default.nix
+++ b/pkgs/development/python-modules/celery-singleton/default.nix
@@ -40,7 +40,7 @@ buildPythonPackage rec {
     redis
   ];
 
-  checkInputs = [
+  nativeCheckInputs = [
     pytestCheckHook
     pytest-celery
     pytest-cov-stub
diff --git a/pkgs/development/python-modules/django-app-helper/default.nix b/pkgs/development/python-modules/django-app-helper/default.nix
index df44fd504147..ba2bd1f8123a 100644
--- a/pkgs/development/python-modules/django-app-helper/default.nix
+++ b/pkgs/development/python-modules/django-app-helper/default.nix
@@ -35,7 +35,7 @@ buildPythonPackage rec {
     six
   ];
 
-  checkInputs = [ django-filer ];
+  nativeCheckInputs = [ django-filer ];
 
   # Tests depend on django-filer, which depends on this package.
   # To avoid infinite recursion, we only enable tests when building passthru.tests.
diff --git a/pkgs/development/python-modules/django-cachalot/default.nix b/pkgs/development/python-modules/django-cachalot/default.nix
index 3b83eb8f6a16..5b6e4e20502e 100644
--- a/pkgs/development/python-modules/django-cachalot/default.nix
+++ b/pkgs/development/python-modules/django-cachalot/default.nix
@@ -31,7 +31,7 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [ django ];
 
-  checkInputs = [
+  nativeCheckInputs = [
     beautifulsoup4
     django-debug-toolbar
     psycopg2
diff --git a/pkgs/development/python-modules/django-ckeditor/default.nix b/pkgs/development/python-modules/django-ckeditor/default.nix
index ca3d81bc7abb..99cfc4b3f795 100644
--- a/pkgs/development/python-modules/django-ckeditor/default.nix
+++ b/pkgs/development/python-modules/django-ckeditor/default.nix
@@ -36,7 +36,7 @@ buildPythonPackage rec {
 
   DJANGO_SETTINGS_MODULE = "ckeditor_demo.settings";
 
-  checkInputs = [
+  nativeCheckInputs = [
     django-extensions
     selenium
   ];
diff --git a/pkgs/development/python-modules/django-filer/default.nix b/pkgs/development/python-modules/django-filer/default.nix
index cece652a68a8..62f414d34629 100644
--- a/pkgs/development/python-modules/django-filer/default.nix
+++ b/pkgs/development/python-modules/django-filer/default.nix
@@ -40,7 +40,7 @@ buildPythonPackage rec {
     heif = [ pillow-heif ];
   };
 
-  checkInputs = [
+  nativeCheckInputs = [
     distutils
     django-app-helper
   ];
diff --git a/pkgs/development/python-modules/django-fsm/default.nix b/pkgs/development/python-modules/django-fsm/default.nix
index a08620117fc6..e15401ec8802 100644
--- a/pkgs/development/python-modules/django-fsm/default.nix
+++ b/pkgs/development/python-modules/django-fsm/default.nix
@@ -24,7 +24,7 @@ buildPythonPackage rec {
 
   dependencies = [ django ];
 
-  checkInputs = [ django-guardian ];
+  nativeCheckInputs = [ django-guardian ];
 
   checkPhase = ''
     ${python.interpreter} tests/manage.py test
diff --git a/pkgs/development/python-modules/django-login-required-middleware/default.nix b/pkgs/development/python-modules/django-login-required-middleware/default.nix
index 05932eacd61d..3adf9ae7c2b7 100644
--- a/pkgs/development/python-modules/django-login-required-middleware/default.nix
+++ b/pkgs/development/python-modules/django-login-required-middleware/default.nix
@@ -24,7 +24,7 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [ django ];
 
-  checkInputs = [ djangorestframework ];
+  nativeCheckInputs = [ djangorestframework ];
 
   pythonImportsCheck = [ "login_required" ];
 
diff --git a/pkgs/development/python-modules/django-sekizai/default.nix b/pkgs/development/python-modules/django-sekizai/default.nix
index 5727b5ac9990..96a61a8a8267 100644
--- a/pkgs/development/python-modules/django-sekizai/default.nix
+++ b/pkgs/development/python-modules/django-sekizai/default.nix
@@ -19,7 +19,7 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [ django-classy-tags ];
 
-  checkInputs = [
+  nativeCheckInputs = [
     pytestCheckHook
     pytest-django
   ];
diff --git a/pkgs/development/python-modules/django-tinymce/default.nix b/pkgs/development/python-modules/django-tinymce/default.nix
index a0eb660c1da9..0381d92aa319 100644
--- a/pkgs/development/python-modules/django-tinymce/default.nix
+++ b/pkgs/development/python-modules/django-tinymce/default.nix
@@ -28,7 +28,7 @@ buildPythonPackage rec {
 
   DJANGO_SETTINGS_MODULE = "tests.settings";
 
-  checkInputs = [
+  nativeCheckInputs = [
     pytest-django
     pytestCheckHook
   ];
diff --git a/pkgs/development/python-modules/djangocms-alias/default.nix b/pkgs/development/python-modules/djangocms-alias/default.nix
index 4fef532d870d..0b19434fe2ea 100644
--- a/pkgs/development/python-modules/djangocms-alias/default.nix
+++ b/pkgs/development/python-modules/djangocms-alias/default.nix
@@ -37,7 +37,7 @@ buildPythonPackage rec {
     django-parler
   ];
 
-  checkInputs = [
+  nativeCheckInputs = [
     beautifulsoup4
     distutils
     django-app-helper
diff --git a/pkgs/development/python-modules/djangorestframework-csv/default.nix b/pkgs/development/python-modules/djangorestframework-csv/default.nix
index 2bccfb402f04..38c38b066a19 100644
--- a/pkgs/development/python-modules/djangorestframework-csv/default.nix
+++ b/pkgs/development/python-modules/djangorestframework-csv/default.nix
@@ -29,7 +29,7 @@ buildPythonPackage rec {
     djangorestframework
   ];
 
-  checkInputs = [
+  nativeCheckInputs = [
     pytestCheckHook
     pytest-django
   ];
diff --git a/pkgs/development/python-modules/djangorestframework-jsonp/default.nix b/pkgs/development/python-modules/djangorestframework-jsonp/default.nix
index 3cca2e0dc79a..c3b3ebfc863c 100644
--- a/pkgs/development/python-modules/djangorestframework-jsonp/default.nix
+++ b/pkgs/development/python-modules/djangorestframework-jsonp/default.nix
@@ -29,7 +29,7 @@ buildPythonPackage rec {
     djangorestframework
   ];
 
-  checkInputs = [
+  nativeCheckInputs = [
     pytestCheckHook
     pytest-django
   ];
diff --git a/pkgs/development/python-modules/draftjs-exporter/default.nix b/pkgs/development/python-modules/draftjs-exporter/default.nix
index f60c84ec0f10..7f263ddd55f9 100644
--- a/pkgs/development/python-modules/draftjs-exporter/default.nix
+++ b/pkgs/development/python-modules/draftjs-exporter/default.nix
@@ -28,7 +28,7 @@ buildPythonPackage rec {
     ];
   };
 
-  checkInputs = optional-dependencies.lxml ++ optional-dependencies.html5lib;
+  nativeCheckInputs = optional-dependencies.lxml ++ optional-dependencies.html5lib;
 
   checkPhase = ''
     # 2 tests in this file randomly fail because they depend on the order of
diff --git a/pkgs/development/python-modules/flask-babel/default.nix b/pkgs/development/python-modules/flask-babel/default.nix
index bac80640b1ac..922c73c8a6a3 100644
--- a/pkgs/development/python-modules/flask-babel/default.nix
+++ b/pkgs/development/python-modules/flask-babel/default.nix
@@ -53,7 +53,7 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "flask_babel" ];
 
-  checkInputs = [
+  nativeCheckInputs = [
     pytest-mock
     pytestCheckHook
   ];
diff --git a/pkgs/development/python-modules/gassist-text/default.nix b/pkgs/development/python-modules/gassist-text/default.nix
index bb04045e58f5..1f68498765ea 100644
--- a/pkgs/development/python-modules/gassist-text/default.nix
+++ b/pkgs/development/python-modules/gassist-text/default.nix
@@ -36,7 +36,7 @@ buildPythonPackage rec {
     requests
   ];
 
-  checkInputs = [ pytestCheckHook ];
+  nativeCheckInputs = [ pytestCheckHook ];
 
   pythonImportsCheck = [ "gassist_text" ];
 
diff --git a/pkgs/development/python-modules/gst-python/default.nix b/pkgs/development/python-modules/gst-python/default.nix
index 2c8d9818f9bb..4654b1cdf1e0 100644
--- a/pkgs/development/python-modules/gst-python/default.nix
+++ b/pkgs/development/python-modules/gst-python/default.nix
@@ -65,7 +65,7 @@ buildPythonPackage rec {
     pygobject3
   ];
 
-  checkInputs = [
+  nativeCheckInputs = [
     gst_all_1.gst-rtsp-server
   ];
 
diff --git a/pkgs/development/python-modules/hist/default.nix b/pkgs/development/python-modules/hist/default.nix
index 6e4da9897e76..bce46ae9abb3 100644
--- a/pkgs/development/python-modules/hist/default.nix
+++ b/pkgs/development/python-modules/hist/default.nix
@@ -35,7 +35,7 @@ buildPythonPackage rec {
     numpy
   ];
 
-  checkInputs = [
+  nativeCheckInputs = [
     pytestCheckHook
     pytest-mpl
   ];
diff --git a/pkgs/development/python-modules/histoprint/default.nix b/pkgs/development/python-modules/histoprint/default.nix
index b6e3f310f7ac..8a6d4169ac50 100644
--- a/pkgs/development/python-modules/histoprint/default.nix
+++ b/pkgs/development/python-modules/histoprint/default.nix
@@ -33,7 +33,7 @@ buildPythonPackage rec {
     uhi
   ];
 
-  checkInputs = [ pytestCheckHook ];
+  nativeCheckInputs = [ pytestCheckHook ];
 
   meta = with lib; {
     description = "Pretty print histograms to the console";
diff --git a/pkgs/development/python-modules/interface-meta/default.nix b/pkgs/development/python-modules/interface-meta/default.nix
index 34754618b5a5..4857a777b241 100644
--- a/pkgs/development/python-modules/interface-meta/default.nix
+++ b/pkgs/development/python-modules/interface-meta/default.nix
@@ -28,7 +28,7 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "interface_meta" ];
 
-  checkInputs = [ pytestCheckHook ];
+  nativeCheckInputs = [ pytestCheckHook ];
 
   meta = {
     homepage = "https://github.com/matthewwardrop/interface_meta";
diff --git a/pkgs/development/python-modules/ipyxact/default.nix b/pkgs/development/python-modules/ipyxact/default.nix
index 2f4e700cf90f..4af5be89cab9 100644
--- a/pkgs/development/python-modules/ipyxact/default.nix
+++ b/pkgs/development/python-modules/ipyxact/default.nix
@@ -13,7 +13,7 @@ buildPythonPackage rec {
   format = "setuptools";
 
   propagatedBuildInputs = [ pyyaml ];
-  checkInputs = [
+  nativeCheckInputs = [
     six
     lxml
   ];
diff --git a/pkgs/development/python-modules/irisclient/default.nix b/pkgs/development/python-modules/irisclient/default.nix
index d3250cdb1aa6..f32fee971009 100644
--- a/pkgs/development/python-modules/irisclient/default.nix
+++ b/pkgs/development/python-modules/irisclient/default.nix
@@ -25,7 +25,7 @@ buildPythonPackage rec {
 
   dependencies = [ requests ];
 
-  checkInputs = [
+  nativeCheckInputs = [
     httmock
     pytestCheckHook
     pytest-mock
diff --git a/pkgs/development/python-modules/iwlib/default.nix b/pkgs/development/python-modules/iwlib/default.nix
index 08348a6de3ab..4b29f6bd1b97 100644
--- a/pkgs/development/python-modules/iwlib/default.nix
+++ b/pkgs/development/python-modules/iwlib/default.nix
@@ -23,7 +23,7 @@ buildPythonPackage rec {
   nativeBuildInputs = [ pytest ];
   pythonImportsCheck = [ "iwlib" ];
 
-  checkInputs = [ pytest ];
+  nativeCheckInputs = [ pytest ];
   checkPhase = "python iwlib/_iwlib_build.py; pytest -v";
 
   meta = with lib; {
diff --git a/pkgs/development/python-modules/json-stream-rs-tokenizer/default.nix b/pkgs/development/python-modules/json-stream-rs-tokenizer/default.nix
index b691dd015eee..826382a7c8dd 100644
--- a/pkgs/development/python-modules/json-stream-rs-tokenizer/default.nix
+++ b/pkgs/development/python-modules/json-stream-rs-tokenizer/default.nix
@@ -49,7 +49,7 @@ buildPythonPackage rec {
   # To avoid infinite recursion, we only enable tests when building passthru.tests.
   doCheck = false;
 
-  checkInputs = [ json-stream ];
+  nativeCheckInputs = [ json-stream ];
 
   pythonImportsCheck = [ "json_stream_rs_tokenizer" ];
 
diff --git a/pkgs/development/python-modules/jupyter-server-fileid/default.nix b/pkgs/development/python-modules/jupyter-server-fileid/default.nix
index 7e39775da161..befaeead34c5 100644
--- a/pkgs/development/python-modules/jupyter-server-fileid/default.nix
+++ b/pkgs/development/python-modules/jupyter-server-fileid/default.nix
@@ -38,7 +38,7 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "jupyter_server_fileid" ];
 
-  checkInputs = [
+  nativeCheckInputs = [
     pytest-jupyter
     pytestCheckHook
   ];
diff --git a/pkgs/development/python-modules/kneed/default.nix b/pkgs/development/python-modules/kneed/default.nix
index f94f9fe64cc7..9a45a112691a 100644
--- a/pkgs/development/python-modules/kneed/default.nix
+++ b/pkgs/development/python-modules/kneed/default.nix
@@ -29,7 +29,7 @@ buildPythonPackage rec {
     scipy
   ];
 
-  checkInputs = [
+  nativeCheckInputs = [
     pytestCheckHook
     pytest-cov-stub
     matplotlib
diff --git a/pkgs/development/python-modules/leidenalg/default.nix b/pkgs/development/python-modules/leidenalg/default.nix
index ce95c5bd7f26..b3493d42bd65 100644
--- a/pkgs/development/python-modules/leidenalg/default.nix
+++ b/pkgs/development/python-modules/leidenalg/default.nix
@@ -34,7 +34,7 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [ igraph ];
 
-  checkInputs = [
+  nativeCheckInputs = [
     ddt
     unittestCheckHook
   ];
diff --git a/pkgs/development/python-modules/linode-metadata/default.nix b/pkgs/development/python-modules/linode-metadata/default.nix
index 03dca820a8aa..31b61c4e2413 100644
--- a/pkgs/development/python-modules/linode-metadata/default.nix
+++ b/pkgs/development/python-modules/linode-metadata/default.nix
@@ -26,7 +26,7 @@ buildPythonPackage rec {
     setuptools
   ];
 
-  checkInputs = [
+  nativeCheckInputs = [
     pytest
     pytest-asyncio
   ];
diff --git a/pkgs/development/python-modules/maison/default.nix b/pkgs/development/python-modules/maison/default.nix
index 72abcafee704..5104c427df82 100644
--- a/pkgs/development/python-modules/maison/default.nix
+++ b/pkgs/development/python-modules/maison/default.nix
@@ -36,7 +36,7 @@ buildPythonPackage rec {
     toml
   ];
 
-  checkInputs = [ pytestCheckHook ];
+  nativeCheckInputs = [ pytestCheckHook ];
 
   pythonImportsCheck = [ "maison" ];
 
diff --git a/pkgs/development/python-modules/merkletools/default.nix b/pkgs/development/python-modules/merkletools/default.nix
index 71e8a51b4e03..eed7d7bc6a18 100644
--- a/pkgs/development/python-modules/merkletools/default.nix
+++ b/pkgs/development/python-modules/merkletools/default.nix
@@ -26,7 +26,7 @@ buildPythonPackage rec {
       --replace "install_requires=install_requires" "install_requires=[],"
   '';
 
-  checkInputs = [ pytestCheckHook ];
+  nativeCheckInputs = [ pytestCheckHook ];
 
   pythonImportsCheck = [ "merkletools" ];
 
diff --git a/pkgs/development/python-modules/music-tag/default.nix b/pkgs/development/python-modules/music-tag/default.nix
index 1c396703cd0c..3816b9b41dbb 100644
--- a/pkgs/development/python-modules/music-tag/default.nix
+++ b/pkgs/development/python-modules/music-tag/default.nix
@@ -18,7 +18,7 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [ mutagen ];
 
-  checkInputs = [ pytestCheckHook ];
+  nativeCheckInputs = [ pytestCheckHook ];
 
   pytestFlagsArray = [ "test" ];
 
diff --git a/pkgs/development/python-modules/netbox-reorder-rack/default.nix b/pkgs/development/python-modules/netbox-reorder-rack/default.nix
index 56e8f2ab6969..1f82cc37fa52 100644
--- a/pkgs/development/python-modules/netbox-reorder-rack/default.nix
+++ b/pkgs/development/python-modules/netbox-reorder-rack/default.nix
@@ -23,7 +23,7 @@ buildPythonPackage rec {
     setuptools
   ];
 
-  checkInputs = [ netbox ];
+  nativeCheckInputs = [ netbox ];
 
   preFixup = ''
     export PYTHONPATH=${netbox}/opt/netbox/netbox:$PYTHONPATH
diff --git a/pkgs/development/python-modules/okta/default.nix b/pkgs/development/python-modules/okta/default.nix
index 0285d6988da6..75198c2da79c 100644
--- a/pkgs/development/python-modules/okta/default.nix
+++ b/pkgs/development/python-modules/okta/default.nix
@@ -52,7 +52,7 @@ buildPythonPackage rec {
     yarl
   ];
 
-  checkInputs = [
+  nativeCheckInputs = [
     pyfakefs
     pytest-asyncio
     pytest-mock
diff --git a/pkgs/development/python-modules/parameterized/default.nix b/pkgs/development/python-modules/parameterized/default.nix
index 62663c9cd9da..de1d98ca7f96 100644
--- a/pkgs/development/python-modules/parameterized/default.nix
+++ b/pkgs/development/python-modules/parameterized/default.nix
@@ -40,7 +40,7 @@ buildPythonPackage rec {
 
   nativeBuildInputs = [ setuptools ];
 
-  checkInputs = [
+  nativeCheckInputs = [
     mock
     pytestCheckHook
   ];
diff --git a/pkgs/development/python-modules/pathspec/default.nix b/pkgs/development/python-modules/pathspec/default.nix
index b3bc489c0b13..bcc07c8ecc44 100644
--- a/pkgs/development/python-modules/pathspec/default.nix
+++ b/pkgs/development/python-modules/pathspec/default.nix
@@ -26,7 +26,7 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "pathspec" ];
 
-  checkInputs = [ unittestCheckHook ];
+  nativeCheckInputs = [ unittestCheckHook ];
 
   passthru.tests = {
     inherit
diff --git a/pkgs/development/python-modules/paver/default.nix b/pkgs/development/python-modules/paver/default.nix
index 90b5b440d0d7..4d08f0415919 100644
--- a/pkgs/development/python-modules/paver/default.nix
+++ b/pkgs/development/python-modules/paver/default.nix
@@ -28,7 +28,7 @@ buildPythonPackage rec {
 
   dependencies = [ six ];
 
-  checkInputs = [
+  nativeCheckInputs = [
     cogapp
     mock
     pytestCheckHook
diff --git a/pkgs/development/python-modules/permissionedforms/default.nix b/pkgs/development/python-modules/permissionedforms/default.nix
index 053786250673..af7450d296ab 100644
--- a/pkgs/development/python-modules/permissionedforms/default.nix
+++ b/pkgs/development/python-modules/permissionedforms/default.nix
@@ -21,7 +21,7 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [ django ];
 
-  checkInputs = [ django-modelcluster ];
+  nativeCheckInputs = [ django-modelcluster ];
 
   checkPhase = ''
     ${python.interpreter} runtests.py
diff --git a/pkgs/development/python-modules/pyTelegramBotAPI/default.nix b/pkgs/development/python-modules/pyTelegramBotAPI/default.nix
index 93ff870e2481..bf28487152fc 100644
--- a/pkgs/development/python-modules/pyTelegramBotAPI/default.nix
+++ b/pkgs/development/python-modules/pyTelegramBotAPI/default.nix
@@ -47,7 +47,7 @@ buildPythonPackage rec {
     watchdog = [ watchdog ];
   };
 
-  checkInputs =
+  nativeCheckInputs =
     [
       pytestCheckHook
       requests
diff --git a/pkgs/development/python-modules/pyperscan/default.nix b/pkgs/development/python-modules/pyperscan/default.nix
index 152911285702..f2fee45f8bee 100644
--- a/pkgs/development/python-modules/pyperscan/default.nix
+++ b/pkgs/development/python-modules/pyperscan/default.nix
@@ -32,7 +32,7 @@ buildPythonPackage rec {
     maturinBuildHook
   ];
 
-  checkInputs = [ pytestCheckHook ];
+  nativeCheckInputs = [ pytestCheckHook ];
 
   buildInputs = [ vectorscan ] ++ lib.optional stdenv.hostPlatform.isDarwin libiconv;
 
diff --git a/pkgs/development/python-modules/pyquery/default.nix b/pkgs/development/python-modules/pyquery/default.nix
index 9f11804f2cf0..1533f719de7e 100644
--- a/pkgs/development/python-modules/pyquery/default.nix
+++ b/pkgs/development/python-modules/pyquery/default.nix
@@ -39,7 +39,7 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "pyquery" ];
 
-  checkInputs = [
+  nativeCheckInputs = [
     pytestCheckHook
     requests
     webob
diff --git a/pkgs/development/python-modules/qasync/default.nix b/pkgs/development/python-modules/qasync/default.nix
index e3626eddd7a6..8fbeaeb627a9 100644
--- a/pkgs/development/python-modules/qasync/default.nix
+++ b/pkgs/development/python-modules/qasync/default.nix
@@ -28,7 +28,7 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [ pyqt5 ];
 
-  checkInputs = [ pytestCheckHook ];
+  nativeCheckInputs = [ pytestCheckHook ];
 
   pythonImportsCheck = [ "qasync" ];
 
diff --git a/pkgs/development/python-modules/range-typed-integers/default.nix b/pkgs/development/python-modules/range-typed-integers/default.nix
index 912bee04ffc7..8684f74d8bd0 100644
--- a/pkgs/development/python-modules/range-typed-integers/default.nix
+++ b/pkgs/development/python-modules/range-typed-integers/default.nix
@@ -24,7 +24,7 @@ buildPythonPackage rec {
 
   nativeBuildInputs = [ setuptools ];
 
-  checkInputs = [ pytestCheckHook ];
+  nativeCheckInputs = [ pytestCheckHook ];
 
   meta = with lib; {
     description = "Package provides integer types that have a specific range of valid values";
diff --git a/pkgs/development/python-modules/screed/default.nix b/pkgs/development/python-modules/screed/default.nix
index 68dfdfb88c76..0ab80e8a4faf 100644
--- a/pkgs/development/python-modules/screed/default.nix
+++ b/pkgs/development/python-modules/screed/default.nix
@@ -21,7 +21,7 @@ buildPythonPackage rec {
   nativeBuildInputs = [ setuptools-scm ];
 
   pythonImportsCheck = [ "screed" ];
-  checkInputs = [ pytestCheckHook ];
+  nativeCheckInputs = [ pytestCheckHook ];
 
   # These tests use the screed CLI and make assumptions on how screed is
   # installed that break with nix. Can be enabled when upstream is fixed.
diff --git a/pkgs/development/python-modules/taskw-ng/default.nix b/pkgs/development/python-modules/taskw-ng/default.nix
index 5dfb9110735c..83d222b73496 100644
--- a/pkgs/development/python-modules/taskw-ng/default.nix
+++ b/pkgs/development/python-modules/taskw-ng/default.nix
@@ -43,7 +43,7 @@ buildPythonPackage rec {
     pytz
   ];
 
-  checkInputs = [ taskwarrior2 ];
+  nativeCheckInputs = [ taskwarrior2 ];
 
   # TODO: doesn't pass because `can_use` fails and `task --version` seems not to be answering.
   # pythonImportsCheck = [ "taskw_ng" ];
diff --git a/pkgs/development/python-modules/telepath/default.nix b/pkgs/development/python-modules/telepath/default.nix
index 3af1ba09950f..07c2e33c0035 100644
--- a/pkgs/development/python-modules/telepath/default.nix
+++ b/pkgs/development/python-modules/telepath/default.nix
@@ -18,7 +18,7 @@ buildPythonPackage rec {
     hash = "sha256-MS4Q41WVSrjFmFjv4fztyf0U2+5WkNU79aPEKv/CeUQ=";
   };
 
-  checkInputs = [ django ];
+  nativeCheckInputs = [ django ];
 
   checkPhase = ''
     ${python.interpreter} -m django test --settings=telepath.test_settings
diff --git a/pkgs/development/python-modules/throttler/default.nix b/pkgs/development/python-modules/throttler/default.nix
index 1c1273c1899d..1814ef82706b 100644
--- a/pkgs/development/python-modules/throttler/default.nix
+++ b/pkgs/development/python-modules/throttler/default.nix
@@ -22,7 +22,7 @@ buildPythonPackage rec {
     hash = "sha256-fE35zPjBUn4e1VRkkIUMtYJ/+LbnUxnxyfnU+UEPwr4=";
   };
 
-  checkInputs = [
+  nativeCheckInputs = [
     aiohttp
     flake8
     pytest
diff --git a/pkgs/development/python-modules/tlv8/default.nix b/pkgs/development/python-modules/tlv8/default.nix
index 4e3045ddff50..dbd5c2c0ddb5 100644
--- a/pkgs/development/python-modules/tlv8/default.nix
+++ b/pkgs/development/python-modules/tlv8/default.nix
@@ -18,7 +18,7 @@ buildPythonPackage rec {
     sha256 = "sha256-G35xMFYasKD3LnGi9q8wBmmFvqgtg0HPdC+y82nxRWA=";
   };
 
-  checkInputs = [ pytestCheckHook ];
+  nativeCheckInputs = [ pytestCheckHook ];
 
   pythonImportsCheck = [ "tlv8" ];
 
diff --git a/pkgs/development/python-modules/uhi/default.nix b/pkgs/development/python-modules/uhi/default.nix
index 500cb3130f39..bf2c170f7384 100644
--- a/pkgs/development/python-modules/uhi/default.nix
+++ b/pkgs/development/python-modules/uhi/default.nix
@@ -29,7 +29,7 @@ buildPythonPackage rec {
     numpy
   ];
 
-  checkInputs = [ pytestCheckHook ];
+  nativeCheckInputs = [ pytestCheckHook ];
 
   meta = with lib; {
     description = "Universal Histogram Interface";
diff --git a/pkgs/development/python-modules/volvooncall/default.nix b/pkgs/development/python-modules/volvooncall/default.nix
index 0e4deae81b5a..2086db481412 100644
--- a/pkgs/development/python-modules/volvooncall/default.nix
+++ b/pkgs/development/python-modules/volvooncall/default.nix
@@ -51,7 +51,7 @@ buildPythonPackage rec {
     ];
   };
 
-  checkInputs = [
+  nativeCheckInputs = [
     mock
     pytest-asyncio
     pytestCheckHook
diff --git a/pkgs/development/python-modules/yubico/default.nix b/pkgs/development/python-modules/yubico/default.nix
index 68da9e13b6c8..7d5a7f4d19a4 100644
--- a/pkgs/development/python-modules/yubico/default.nix
+++ b/pkgs/development/python-modules/yubico/default.nix
@@ -17,7 +17,7 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [ pyusb ];
 
-  checkInputs = [ pytestCheckHook ];
+  nativeCheckInputs = [ pytestCheckHook ];
   pythonImportsCheck = [ "yubico" ];
 
   disabledTests = [
diff --git a/pkgs/servers/mail/mailman/package.nix b/pkgs/servers/mail/mailman/package.nix
index cb5dc354cf74..dfecaf0b86ca 100644
--- a/pkgs/servers/mail/mailman/package.nix
+++ b/pkgs/servers/mail/mailman/package.nix
@@ -46,7 +46,7 @@ buildPythonPackage rec {
     zope-configuration
   ];
 
-  checkInputs = [
+  nativeCheckInputs = [
     sphinx
   ];
 
diff --git a/pkgs/tools/virtualization/mkosi/default.nix b/pkgs/tools/virtualization/mkosi/default.nix
index 1163a909fec3..ccd4f499c6a3 100644
--- a/pkgs/tools/virtualization/mkosi/default.nix
+++ b/pkgs/tools/virtualization/mkosi/default.nix
@@ -118,7 +118,7 @@ buildPythonApplication rec {
     ./tools/make-man-page.sh
   '';
 
-  checkInputs = [
+  nativeCheckInputs = [
     pytestCheckHook
   ];
 
