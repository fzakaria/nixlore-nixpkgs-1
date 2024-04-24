From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.django-allauth: 0.62.0 -> 0.63.0
Date: Wed, 24 Apr 2024 14:48:25 +0000
Message-ID: <306556.patch.b9d0d9100032@nixpkgs.nixlore.dev>
In-Reply-To: <306556@nixpkgs.nixlore.dev>
References: <306556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306556/commits/b9d0d9100032466dcfddd84c2ab7ddef922969af
X-GitHub-Login: gekoke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Gregor Grigorjan <gregor@grigorjan.net>
---
 .../python-modules/django-allauth/default.nix | 25 ++++++++++++-------
 1 file changed, 16 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/django-allauth/default.nix b/pkgs/development/python-modules/django-allauth/default.nix
index 62c39316b7c3..a707a0d345cc 100644
--- a/pkgs/development/python-modules/django-allauth/default.nix
+++ b/pkgs/development/python-modules/django-allauth/default.nix
@@ -28,7 +28,7 @@
 
 buildPythonPackage rec {
   pname = "django-allauth";
-  version = "0.62.0";
+  version = "0.63.0";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
@@ -37,7 +37,7 @@ buildPythonPackage rec {
     owner = "pennersr";
     repo = "django-allauth";
     rev = "refs/tags/${version}";
-    hash = "sha256-lcyxQ2mcFPZfcapl4s2+PgSpJ041eUuHWJngdhWze/4=";
+    hash = "sha256-+8UYQMoocZrEehrHzRCDkdcH+n3w519qArhL3IxiD4c=";
   };
 
   nativeBuildInputs = [
@@ -46,18 +46,25 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [
     django
-    pyjwt
-    python3-openid
-    requests
-    requests-oauthlib
-  ] ++ pyjwt.optional-dependencies.crypto;
+  ];
 
   passthru.optional-dependencies = {
+    mfa = [
+      qrcode
+    ];
+    openid = [
+      python3-openid
+    ];
     saml = [
       python3-saml
     ];
-    mfa = [
-      qrcode
+    socialaccount = [
+      pyjwt
+      requests
+      requests-oauthlib
+    ] ++ pyjwt.optional-dependencies.crypto;
+    steam = [
+      python3-openid
     ];
   };
 
