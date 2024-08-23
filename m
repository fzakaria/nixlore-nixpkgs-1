From: "Andrew Kvalheim" <andrew@kvalhe.im>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fixup! python3Packages.matrix-nio: permit insecure Olm during check phase
Date: Fri, 23 Aug 2024 05:37:48 +0000
Message-ID: <336694.patch.b06183aacabb@nixpkgs.nixlore.dev>
In-Reply-To: <336694@nixpkgs.nixlore.dev>
References: <336694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336694/commits/b06183aacabb6d520cdea89c6dd2ebffc719fabd
X-GitHub-Login: AndrewKvalheim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/matrix-nio/default.nix     | 25 ++++++++-----------
 1 file changed, 11 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/python-modules/matrix-nio/default.nix b/pkgs/development/python-modules/matrix-nio/default.nix
index 5d80c571efe4..9881ef756e6f 100644
--- a/pkgs/development/python-modules/matrix-nio/default.nix
+++ b/pkgs/development/python-modules/matrix-nio/default.nix
@@ -22,6 +22,9 @@
   peewee,
   python-olm,
 
+  # transitive dependencies
+  olm,
+
   # tests
   aioresponses,
   faker,
@@ -41,19 +44,7 @@
 }:
 
 let
-  permitInsecureOlm = map (
-    pythonPackage:
-    pythonPackage.override (
-      lib.optionalAttrs (pythonPackage.pname == "python-olm") (
-        let
-          olm = lib.findFirst (p: p.pname == "olm") null pythonPackage.buildInputs;
-        in
-        {
-          olm = olm.overrideAttrs (lib.addMetaAttrs { knownVulnerabilities = [ ]; });
-        }
-      )
-    )
-  );
+  olm-unsafe = olm.overrideAttrs (lib.addMetaAttrs { knownVulnerabilities = [ ]; });
 in
 buildPythonPackage rec {
   pname = "matrix-nio";
@@ -98,7 +89,13 @@ buildPythonPackage rec {
     pytest-aiohttp
     pytest-benchmark
     pytestCheckHook
-  ] ++ permitInsecureOlm passthru.optional-dependencies.e2e;
+
+    # e2e
+    atomicwrites
+    cachetools
+    (python-olm.override { olm = olm-unsafe; }) # Permit vulnerabilities during tests
+    peewee
+  ];
 
   pytestFlagsArray = [ "--benchmark-disable" ];
 
