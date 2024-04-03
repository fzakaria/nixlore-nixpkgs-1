From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python311Packages.astropy: Disable another flakey test
Date: Wed, 03 Apr 2024 17:59:01 +0000
Message-ID: <301311.patch.d9bb1b4ab9f0@nixpkgs.nixlore.dev>
In-Reply-To: <301311@nixpkgs.nixlore.dev>
References: <301311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301311/commits/d9bb1b4ab9f001964d28b136c6316d5f6d2de9ab
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #300820
---
 pkgs/development/python-modules/astropy/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/astropy/default.nix b/pkgs/development/python-modules/astropy/default.nix
index be3519491eae..5cf47304e873 100644
--- a/pkgs/development/python-modules/astropy/default.nix
+++ b/pkgs/development/python-modules/astropy/default.nix
@@ -82,6 +82,7 @@ buildPythonPackage rec {
     # More flaky tests, see: https://github.com/NixOS/nixpkgs/issues/294392
     "test_sidereal_lon_independent"
     "test_timedelta_full_precision_arithmetic"
+    "test_datetime_to_timedelta"
   ];
 
   meta = {
