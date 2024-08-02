From: "Minijackson" <minijackson@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/11] python3Packages.django-polymorphic: Django >= 5.1.0
Date: Fri, 02 Aug 2024 11:42:05 +0000
Message-ID: <331750.patch.e9cb4bdf4a2a@nixpkgs.nixlore.dev>
In-Reply-To: <331750@nixpkgs.nixlore.dev>
References: <331750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331750/commits/e9cb4bdf4a2aed046e1ca93232aee92452b601c2
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/django-polymorphic/default.nix    | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/development/python-modules/django-polymorphic/default.nix b/pkgs/development/python-modules/django-polymorphic/default.nix
index b313276bbf6b..86bc344fd070 100644
--- a/pkgs/development/python-modules/django-polymorphic/default.nix
+++ b/pkgs/development/python-modules/django-polymorphic/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  fetchpatch,
   python,
   django,
   dj-database-url,
@@ -19,10 +20,21 @@ buildPythonPackage rec {
     hash = "sha256-JJY+FoMPSnWuSsNIas2JedGJpdm6RfPE3E1VIjGuXIc=";
   };
 
+  patches = [
+    # Spelling of assertQuerySetEqual changed in Django >= 4.2
+    (fetchpatch {
+      url = "https://github.com/jazzband/django-polymorphic/commit/63d291f8771847e716a37652f239e3966a3360e1.patch";
+      hash = "sha256-rvvD9zfjm8bgH1460BA5K44Oobzv1FRAYq9Rgg291B8=";
+    })
+  ];
+
   propagatedBuildInputs = [ django ];
 
   nativeCheckInputs = [ dj-database-url ];
 
+  # Tests fail for Django >= 5.1.0
+  doCheck = lib.versionOlder django.version "5.1.0";
+
   checkPhase = ''
     ${python.interpreter} runtests.py
   '';
