From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python312Packages.keystoneauth1: 5.8.0 -> 5.9.1, define optional-dependencies
Date: Thu, 26 Dec 2024 21:06:19 +0000
Message-ID: <368412.patch.f6f7c1f5b4e7@nixpkgs.nixlore.dev>
In-Reply-To: <368412@nixpkgs.nixlore.dev>
References: <368412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368412/commits/f6f7c1f5b4e7fb660f8c3ba1d2e2a616e241b648
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/keystoneauth1/default.nix  | 44 ++++++++++++-------
 1 file changed, 27 insertions(+), 17 deletions(-)

diff --git a/pkgs/development/python-modules/keystoneauth1/default.nix b/pkgs/development/python-modules/keystoneauth1/default.nix
index a9efd42dc9d2..2a297b2f4617 100644
--- a/pkgs/development/python-modules/keystoneauth1/default.nix
+++ b/pkgs/development/python-modules/keystoneauth1/default.nix
@@ -3,6 +3,7 @@
   buildPythonPackage,
   fetchPypi,
   betamax,
+  fixtures,
   hacking,
   iso8601,
   lxml,
@@ -17,21 +18,21 @@
   requests-kerberos,
   requests-mock,
   setuptools,
-  six,
   stestr,
   stevedore,
   testresources,
   testtools,
+  typing-extensions,
 }:
 
 buildPythonPackage rec {
   pname = "keystoneauth1";
-  version = "5.8.0";
+  version = "5.9.1";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-MVfCEuEhFk3mTWPl734dqtK9NkmmjeHpcbdodwGe8cQ=";
+    hash = "sha256-+wxm2ELVuWR1ImT/8gs7Src2ENZtm40g0Nz3lroJ3EM=";
   };
 
   postPatch = ''
@@ -42,30 +43,39 @@ buildPythonPackage rec {
 
   build-system = [ setuptools ];
 
-  dependencies = [
-    betamax
-    iso8601
-    lxml
-    oauthlib
-    os-service-types
-    pbr
-    requests
-    requests-kerberos
-    six
-    stevedore
-  ];
+  dependencies =
+    [
+      iso8601
+      os-service-types
+      pbr
+      requests
+      stevedore
+      typing-extensions
+    ]
+    # TODO: remove this workaround and fix breakages
+    ++ lib.flatten (builtins.attrValues optional-dependencies);
+
+  optional-dependencies = {
+    betamax = [
+      betamax
+      fixtures
+      pyyaml
+    ];
+    kerberos = [ requests-kerberos ];
+    oauth1 = [ oauthlib ];
+    saml2 = [ lxml ];
+  };
 
   nativeCheckInputs = [
     hacking
     oslo-config
     oslo-utils
     pycodestyle
-    pyyaml
     requests-mock
     stestr
     testresources
     testtools
-  ];
+  ] ++ lib.flatten (builtins.attrValues optional-dependencies);
 
   # test_keystoneauth_betamax_fixture is incompatible with urllib3 2.0.0
   # https://bugs.launchpad.net/keystoneauth/+bug/2020112
