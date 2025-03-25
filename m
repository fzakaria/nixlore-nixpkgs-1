From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python312Packages.certbot-dns-google: don't depend on oauth2client
Date: Tue, 25 Mar 2025 05:00:59 +0000
Message-ID: <392968.patch.38b08b664c76@nixpkgs.nixlore.dev>
In-Reply-To: <392968@nixpkgs.nixlore.dev>
References: <392968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392968/commits/38b08b664c766a6ea642ff5468d53074c372ea02
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The dependency was removed in https://github.com/certbot/certbot/pull/9670.
---
 .../certbot-dns-google/default.nix               | 16 +++++++---------
 1 file changed, 7 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/certbot-dns-google/default.nix b/pkgs/development/python-modules/certbot-dns-google/default.nix
index 1061502b7bac..ed1d24e44ba4 100644
--- a/pkgs/development/python-modules/certbot-dns-google/default.nix
+++ b/pkgs/development/python-modules/certbot-dns-google/default.nix
@@ -3,33 +3,31 @@
   acme,
   certbot,
   google-api-python-client,
-  oauth2client,
+  google-auth,
   pytestCheckHook,
-  pythonOlder,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "certbot-dns-google";
-  format = "setuptools";
-
   inherit (certbot) src version;
-  disabled = pythonOlder "3.6";
+  pyproject = true;
 
   sourceRoot = "${src.name}/certbot-dns-google";
 
-  propagatedBuildInputs = [
+  build-system = [ setuptools ];
+
+  dependencies = [
     acme
     certbot
     google-api-python-client
-    oauth2client
+    google-auth
   ];
 
   nativeCheckInputs = [ pytestCheckHook ];
 
   pytestFlagsArray = [
     "-p no:cacheprovider"
-    # https://github.com/certbot/certbot/issues/9988
-    "-Wignore::DeprecationWarning"
   ];
 
   meta = certbot.meta // {
