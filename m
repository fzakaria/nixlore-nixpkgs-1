From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] python312Packages.flask-sslify: refactor
Date: Sun, 12 Jan 2025 05:11:48 +0000
Message-ID: <373118.patch.62b4c800b379@nixpkgs.nixlore.dev>
In-Reply-To: <373118@nixpkgs.nixlore.dev>
References: <373118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373118/commits/62b4c800b379407b9c7c87d299fed6cc4ae0e6c4
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/flask-sslify/default.nix       | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/flask-sslify/default.nix b/pkgs/development/python-modules/flask-sslify/default.nix
index f384c875a770..70269342763a 100644
--- a/pkgs/development/python-modules/flask-sslify/default.nix
+++ b/pkgs/development/python-modules/flask-sslify/default.nix
@@ -3,27 +3,32 @@
   fetchPypi,
   buildPythonPackage,
   flask,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "flask-sslify";
   version = "0.1.5";
+  pyproject = true;
 
   src = fetchPypi {
     pname = "Flask-SSLify";
     inherit version;
-    sha256 = "0gjl1m828z5dm3c5dpc2qjgi4llf84cp72mafr0ib5fd14y1sgnk";
+    hash = "sha256-0z4dPAnNlRVBdqqKcxlBjlISn8SC3VbYqK18JFANVD4=";
   };
 
-  propagatedBuildInputs = [ flask ];
+  build-system = [ setuptools ];
 
+  dependencies = [ flask ];
+
+  # no tests
   doCheck = false;
   pythonImportsCheck = [ "flask_sslify" ];
 
-  meta = with lib; {
+  meta = {
     description = "Flask extension that redirects all incoming requests to HTTPS";
     homepage = "https://github.com/kennethreitz42/flask-sslify";
-    license = licenses.bsd2;
-    maintainers = with maintainers; [ zhaofengli ];
+    license = lib.licenses.bsd2;
+    maintainers = with lib.maintainers; [ zhaofengli ];
   };
 }
