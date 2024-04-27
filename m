From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 65/66] python311Packages.astropy: Disable another flakey test
Date: Sat, 27 Apr 2024 08:53:44 +0000
Message-ID: <307168.patch.60d97f34de9e@nixpkgs.nixlore.dev>
In-Reply-To: <307168@nixpkgs.nixlore.dev>
References: <307168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307168/commits/60d97f34de9efaf0c01c6336df03f5b8c54ff478
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #300820

(cherry picked from commit d9bb1b4ab9f001964d28b136c6316d5f6d2de9ab)
---
 pkgs/development/python-modules/astropy/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/astropy/default.nix b/pkgs/development/python-modules/astropy/default.nix
index 0a70e40e9e8a..f8d7c78b55c8 100644
--- a/pkgs/development/python-modules/astropy/default.nix
+++ b/pkgs/development/python-modules/astropy/default.nix
@@ -79,6 +79,7 @@ buildPythonPackage rec {
     # May fail due to parallelism, see:
     # https://github.com/astropy/astropy/issues/15441
     "TestUnifiedOutputRegistry"
+    "test_datetime_to_timedelta"
   ];
 
   meta = {
