From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.django-mfa3: 0.13.0 -> 0.15.1
Date: Sun, 23 Mar 2025 19:09:57 +0000
Message-ID: <392488.patch.dd87b173d271@nixpkgs.nixlore.dev>
In-Reply-To: <392488@nixpkgs.nixlore.dev>
References: <392488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392488/commits/dd87b173d2717f7a6e2b4ed023744b353ad19109
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/xi/django-mfa3/compare/refs/tags/0.13.0...0.15.1

Changelog: https://github.com/xi/django-mfa3/blob/refs/tags/0.15.1/CHANGES.md
---
 .../python-modules/django-mfa3/default.nix        | 15 ++-------------
 1 file changed, 2 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/django-mfa3/default.nix b/pkgs/development/python-modules/django-mfa3/default.nix
index 7d481e3603a8..fe1c247ca603 100644
--- a/pkgs/development/python-modules/django-mfa3/default.nix
+++ b/pkgs/development/python-modules/django-mfa3/default.nix
@@ -8,31 +8,20 @@
   fido2,
   qrcode,
   python,
-  fetchpatch,
 }:
 
 buildPythonPackage rec {
   pname = "django-mfa3";
-  version = "0.13.0";
+  version = "0.15.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "xi";
     repo = "django-mfa3";
     tag = version;
-    hash = "sha256-O8po7VevqyHlP2isnNnLbpgfs1p4sFezxIZKMTgnwuY=";
+    hash = "sha256-HcurgGSzPnKVRpL9NVq0vkCmYDvj/HoWYVbnIrK5pSI=";
   };
 
-  patches = [
-    # Fix for tests.tests.FIDO2Test.test_origin_https
-    # https://github.com/xi/django-mfa3/issues/24
-    (fetchpatch {
-      url = "https://github.com/xi/django-mfa3/commit/49003746783e32cd60e55c4593bef5d7e709c4bd.patch";
-      hash = "sha256-D3fPURAB+RC16fSd2COpCIcmjZW/1h92GOOhRczSVec=";
-      name = "test_origin_https_fix.patch";
-    })
-  ];
-
   build-system = [ setuptools ];
 
   dependencies = [
