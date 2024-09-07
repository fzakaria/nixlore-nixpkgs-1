From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] python311Packages.aiorussound: disable
Date: Sat, 07 Sep 2024 02:02:40 +0000
Message-ID: <340234.patch.798b763e118f@nixpkgs.nixlore.dev>
In-Reply-To: <340234@nixpkgs.nixlore.dev>
References: <340234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340234/commits/798b763e118feffe45f426174287c372f1dd9cd2
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aiorussound/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/aiorussound/default.nix b/pkgs/development/python-modules/aiorussound/default.nix
index 248511f4a36d..3e700c818985 100644
--- a/pkgs/development/python-modules/aiorussound/default.nix
+++ b/pkgs/development/python-modules/aiorussound/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  pythonOlder,
 
   # build-system
   poetry-core,
@@ -19,6 +20,9 @@ buildPythonPackage rec {
   version = "3.0.5";
   pyproject = true;
 
+  # requires newer f-strings introduced in 3.12
+  disabled = pythonOlder "3.12";
+
   src = fetchFromGitHub {
     owner = "noahhusby";
     repo = "aiorussound";
