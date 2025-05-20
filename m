From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.django-auditlog: fix tests
Date: Tue, 20 May 2025 05:10:28 +0000
Message-ID: <408945.patch.21e09dce2acd@nixpkgs.nixlore.dev>
In-Reply-To: <408945@nixpkgs.nixlore.dev>
References: <408945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408945/commits/21e09dce2acd5efe4160aca6b25f1e40e2e055e1
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/django-auditlog/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/django-auditlog/default.nix b/pkgs/development/python-modules/django-auditlog/default.nix
index 9a2cb264f816..4b488a328ae8 100644
--- a/pkgs/development/python-modules/django-auditlog/default.nix
+++ b/pkgs/development/python-modules/django-auditlog/default.nix
@@ -50,11 +50,13 @@ buildPythonPackage rec {
   checkPhase = ''
     runHook preCheck
 
+    cd auditlog_tests
     # strip escape codes otherwise tests fail
     # see https://github.com/jazzband/django-auditlog/issues/644
     TEST_DB_USER=$PGUSER \
     TEST_DB_HOST=$PGHOST \
-    ${python.interpreter} runtests.py | cat
+    ${python.interpreter} ./manage.py test | cat
+    cd ..
 
     runHook postCheck
   '';
