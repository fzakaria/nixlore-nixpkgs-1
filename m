From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.reflex-hosting-cli: fix by relaxing rich
Date: Thu, 17 Apr 2025 15:30:05 +0000
Message-ID: <399501.patch.02107ad3c85e@nixpkgs.nixlore.dev>
In-Reply-To: <399501@nixpkgs.nixlore.dev>
References: <399501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399501/commits/02107ad3c85ed9f8ee8810f8336c244a2ca2f0a4
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/reflex-hosting-cli/default.nix     | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/reflex-hosting-cli/default.nix b/pkgs/development/python-modules/reflex-hosting-cli/default.nix
index cd279c31760f..86c4b10b076f 100644
--- a/pkgs/development/python-modules/reflex-hosting-cli/default.nix
+++ b/pkgs/development/python-modules/reflex-hosting-cli/default.nix
@@ -28,7 +28,10 @@ buildPythonPackage rec {
     hash = "sha256-kp2S3xnclMktEi6aqMBahQVZQeLriSigq77mRu+7A9I=";
   };
 
-  pythonRelaxDeps = [ "pipdeptree" ];
+  pythonRelaxDeps = [
+    "pipdeptree"
+    "rich"
+  ];
 
   build-system = [ poetry-core ];
 
@@ -55,10 +58,10 @@ buildPythonPackage rec {
   # no tests on pypi
   doCheck = false;
 
-  meta = with lib; {
+  meta = {
     description = "Reflex Hosting CLI";
     homepage = "https://pypi.org/project/reflex-hosting-cli/";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ pbsds ];
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ pbsds ];
   };
 }
