From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.rq: 2.3.3 -> 2.4
Date: Tue, 17 Jun 2025 12:43:06 +0000
Message-ID: <417521.patch.a227d0520eb7@nixpkgs.nixlore.dev>
In-Reply-To: <417521@nixpkgs.nixlore.dev>
References: <417521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417521/commits/a227d0520eb7c066d669d301df2108a5b61e529f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/rq/default.nix | 12 ++----------
 1 file changed, 2 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/rq/default.nix b/pkgs/development/python-modules/rq/default.nix
index bcb757a0411b..fd802dd70f70 100644
--- a/pkgs/development/python-modules/rq/default.nix
+++ b/pkgs/development/python-modules/rq/default.nix
@@ -3,7 +3,6 @@
   stdenv,
   fetchFromGitHub,
   buildPythonPackage,
-  fetchpatch,
 
   # build-system
   hatchling,
@@ -22,23 +21,16 @@
 
 buildPythonPackage rec {
   pname = "rq";
-  version = "2.3.3";
+  version = "2.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "rq";
     repo = "rq";
     tag = "v${version}";
-    hash = "sha256-NUs544J/pC2QNyR2aIlac2P06so7JmB2P6FB/gmR7wI=";
+    hash = "sha256-7aq9JeyM+IjlRPgh4gs1DmkF0hU5EasgTuUPPlf8960=";
   };
 
-  patches = [
-    (fetchpatch {
-      url = "https://github.com/rq/rq/commit/18c0f30c6aa0de2c55fba64105b1cb0495d728cf.patch";
-      hash = "sha256-woWW8SkKXrMyDW+tY+ItxO/tuHHuuZhW+OJxwTTZucI=";
-    })
-  ];
-
   build-system = [ hatchling ];
 
   dependencies = [
