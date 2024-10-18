From: "Erno Hopearuoho" <erno.hopearuoho@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] present: fix crash caused by dependency fixes #348788
Date: Fri, 18 Oct 2024 06:22:24 +0000
Message-ID: <349466.patch.0d142d97418c@nixpkgs.nixlore.dev>
In-Reply-To: <349466@nixpkgs.nixlore.dev>
References: <349466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349466/commits/0d142d97418ce2e91e949e030406f508b6468d6f
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 55cabd03a04ffca1f07edc66d0154f1439687e30)
---
 pkgs/misc/present/default.nix | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/pkgs/misc/present/default.nix b/pkgs/misc/present/default.nix
index 6ed15f03e6e4..677b5485944c 100644
--- a/pkgs/misc/present/default.nix
+++ b/pkgs/misc/present/default.nix
@@ -1,5 +1,16 @@
 { lib, python3Packages, fetchPypi }:
 
+let
+    # https://github.com/NixOS/nixpkgs/issues/348788
+    mistune_2 = python3Packages.mistune.overridePythonAttrs(oldAttrs: rec {
+      version = "2.0.5";
+      src =  fetchPypi {
+        inherit (oldAttrs) pname;
+        inherit version;
+        hash = "sha256-AkYRPLJJLbh1xr5Wl0p8iTMzvybNkokchfYxUc7gnTQ=";
+      };
+    });
+in
 python3Packages.buildPythonPackage rec {
   pname = "present";
   version = "0.6.0";
@@ -14,7 +25,7 @@ python3Packages.buildPythonPackage rec {
     pyyaml
     pyfiglet
     asciimatics
-    mistune
+    mistune_2
   ];
 
   pythonImportsCheck = [ "present" ];
