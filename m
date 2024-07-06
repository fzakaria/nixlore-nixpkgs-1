From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.flask-cors: add key reverse-dependencies to passthru.tests
Date: Sat, 06 Jul 2024 18:20:46 +0000
Message-ID: <325090.patch.19e49c4b866e@nixpkgs.nixlore.dev>
In-Reply-To: <325090@nixpkgs.nixlore.dev>
References: <325090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325090/commits/19e49c4b866eda859e44a4424def479885d6b4f7
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/flask-cors/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/python-modules/flask-cors/default.nix b/pkgs/development/python-modules/flask-cors/default.nix
index 2456aa9ab52a..b9d62fcbd8e0 100644
--- a/pkgs/development/python-modules/flask-cors/default.nix
+++ b/pkgs/development/python-modules/flask-cors/default.nix
@@ -6,6 +6,10 @@
   packaging,
   pytestCheckHook,
   setuptools,
+
+  # for passthru.tests
+  aiobotocore,
+  moto,
 }:
 
 buildPythonPackage rec {
@@ -29,6 +33,10 @@ buildPythonPackage rec {
     packaging
   ];
 
+  passthru.tests = {
+    inherit aiobotocore moto;
+  };
+
   meta = with lib; {
     description = "Flask extension adding a decorator for CORS support";
     homepage = "https://github.com/corydolphin/flask-cors";
