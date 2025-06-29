From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.acme-tiny: 5.0.1 -> 5.0.2
Date: Sun, 29 Jun 2025 03:37:06 +0000
Message-ID: <420908.patch.9a6e279d3a88@nixpkgs.nixlore.dev>
In-Reply-To: <420908@nixpkgs.nixlore.dev>
References: <420908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420908/commits/9a6e279d3a88b5275c015ea0fd3cb6bc646f3e73
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/acme-tiny/default.nix            | 13 ++++++-------
 1 file changed, 6 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/acme-tiny/default.nix b/pkgs/development/python-modules/acme-tiny/default.nix
index 368bb2cc2f85..136939fdb57b 100644
--- a/pkgs/development/python-modules/acme-tiny/default.nix
+++ b/pkgs/development/python-modules/acme-tiny/default.nix
@@ -11,12 +11,13 @@
 
 buildPythonPackage rec {
   pname = "acme-tiny";
-  version = "5.0.1";
+  version = "5.0.2";
   pyproject = true;
 
   src = fetchPypi {
-    inherit pname version;
-    sha256 = "378549808eece574c3b5dcea82b216534949423d5c7ac241d9419212d676bc8d";
+    pname = "acme_tiny";
+    inherit version;
+    hash = "sha256-s84ZVYPcLxOnxvqQBS+Ks0myMtvCZ62cv0co6u2E3dg=";
   };
 
   patchPhase = ''
@@ -35,14 +36,12 @@ buildPythonPackage rec {
     fuse
   ];
 
-  doCheck = false; # seems to hang, not sure
-
   pythonImportsCheck = [ "acme_tiny" ];
 
-  meta = with lib; {
+  meta = {
     description = "Tiny script to issue and renew TLS certs from Let's Encrypt";
     mainProgram = "acme-tiny";
     homepage = "https://github.com/diafygi/acme-tiny";
-    license = licenses.mit;
+    license = lib.licenses.mit;
   };
 }
