From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python311Packages.django-import-export: add optional-dependencies
Date: Sat, 18 May 2024 12:58:36 +0000
Message-ID: <312650.patch.63e1bf13d579@nixpkgs.nixlore.dev>
In-Reply-To: <312650@nixpkgs.nixlore.dev>
References: <312650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312650/commits/63e1bf13d579e441b4d6d6b7e715f7b1837a6cf4
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../django-import-export/default.nix          | 28 +++++++++++++++++--
 1 file changed, 26 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/django-import-export/default.nix b/pkgs/development/python-modules/django-import-export/default.nix
index 92e5daf6fd29..b0e89e389274 100644
--- a/pkgs/development/python-modules/django-import-export/default.nix
+++ b/pkgs/development/python-modules/django-import-export/default.nix
@@ -34,13 +34,37 @@ buildPythonPackage rec {
     diff-match-patch
     django
     tablib
-  ] ++ (with tablib.optional-dependencies; html ++ ods ++ xls ++ xlsx ++ yaml);
+  ];
+
+  passthru.optional-dependencies = {
+    all = [
+      tablib
+    ] ++ tablib.optional-dependencies.all;
+    cli = [
+      tablib
+    ] ++ tablib.optional-dependencies.cli;
+    ods = [
+      tablib
+    ] ++ tablib.optional-dependencies.ods;
+    pandas = [
+      tablib
+    ] ++ tablib.optional-dependencies.pandas;
+    xls = [
+      tablib
+    ] ++ tablib.optional-dependencies.xls;
+    xlsx = [
+      tablib
+    ] ++ tablib.optional-dependencies.xlsx;
+    yaml = [
+      tablib
+    ] ++ tablib.optional-dependencies.yaml;
+  };
 
   nativeCheckInputs = [
     chardet
     psycopg2
     pytz
-  ];
+  ] ++ lib.flatten (builtins.attrValues passthru.optional-dependencies);
 
   checkPhase = ''
     runHook preCheck
