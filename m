From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] python312Packages.flask-versioned: refactor
Date: Sun, 12 Jan 2025 05:11:50 +0000
Message-ID: <373118.patch.b4e5418dc1ea@nixpkgs.nixlore.dev>
In-Reply-To: <373118@nixpkgs.nixlore.dev>
References: <373118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373118/commits/b4e5418dc1ea5531f86b82f66f4a736ca1e2b606
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../flask-versioned/default.nix               | 21 ++++++++++++++-----
 1 file changed, 16 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/flask-versioned/default.nix b/pkgs/development/python-modules/flask-versioned/default.nix
index aad90cef178b..dd47e310eaf3 100644
--- a/pkgs/development/python-modules/flask-versioned/default.nix
+++ b/pkgs/development/python-modules/flask-versioned/default.nix
@@ -2,26 +2,37 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  setuptools,
   flask,
+  pytestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage {
   pname = "flask-versioned";
   version = "0.9.4";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pilt";
     repo = "flask-versioned";
     rev = "38046fb53a09060de437c90a5f7370a6b94ffc31"; # no tags
-    sha256 = "1wim9hvx7lxzfg35c0nc7p34j4vw9mzisgijlz4ibgykah4g1y37";
+    hash = "sha256-Z/jwCFTTvxXJpzI+HX9NfBNJxj3MAlbGc7/T0zdMNfI=";
   };
 
-  propagatedBuildInputs = [ flask ];
+  build-system = [ setuptools ];
 
-  meta = with lib; {
+  dependencies = [ flask ];
+
+  pythonImportsCheck = [ "flaskext.versioned" ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonNamespaces = [ "flaskext" ];
+
+  meta = {
     description = "Flask plugin to rewrite file paths to add version info";
     homepage = "https://github.com/pilt/flask-versioned";
-    license = licenses.bsd3;
+    license = lib.licenses.bsd3;
     maintainers = [ ];
   };
 }
