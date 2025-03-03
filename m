From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.django-cachalot: fix build
Date: Mon, 03 Mar 2025 01:34:23 +0000
Message-ID: <386545.patch.0fc0b1b69878@nixpkgs.nixlore.dev>
In-Reply-To: <386545@nixpkgs.nixlore.dev>
References: <386545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386545/commits/0fc0b1b69878066b3711131fea3679f8deed13aa
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes https://hydra.nixos.org/build/290691697
---
 .../python-modules/django-cachalot/default.nix         | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/python-modules/django-cachalot/default.nix b/pkgs/development/python-modules/django-cachalot/default.nix
index 4651937339c6..3b83eb8f6a16 100644
--- a/pkgs/development/python-modules/django-cachalot/default.nix
+++ b/pkgs/development/python-modules/django-cachalot/default.nix
@@ -5,6 +5,7 @@
   django,
   django-debug-toolbar,
   psycopg2,
+  jinja2,
   beautifulsoup4,
   python,
   pytz,
@@ -34,11 +35,20 @@ buildPythonPackage rec {
     beautifulsoup4
     django-debug-toolbar
     psycopg2
+    jinja2
     pytz
   ];
 
   pythonImportsCheck = [ "cachalot" ];
 
+  # disable broken pinning test
+  preCheck = ''
+    substituteInPlace cachalot/tests/read.py \
+      --replace-fail \
+        "def test_explain(" \
+        "def _test_explain("
+  '';
+
   checkPhase = ''
     runHook preCheck
     ${python.interpreter} runtests.py
