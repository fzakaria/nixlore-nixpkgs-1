From: "Vinny Meller" <vinnymeller@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.uxsim: 1.7.2 -> 1.7.5
Date: Fri, 28 Mar 2025 15:43:09 +0000
Message-ID: <394034.patch.55d69150599a@nixpkgs.nixlore.dev>
In-Reply-To: <394034@nixpkgs.nixlore.dev>
References: <394034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394034/commits/55d69150599a258c6e12b6d0dc91b5a686df7026
X-GitHub-Login: vinnymeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/uxsim/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/uxsim/default.nix b/pkgs/development/python-modules/uxsim/default.nix
index 345d78df0aeb..22178e31b47e 100644
--- a/pkgs/development/python-modules/uxsim/default.nix
+++ b/pkgs/development/python-modules/uxsim/default.nix
@@ -8,6 +8,7 @@
   python,
   dill,
   matplotlib,
+  networkx,
   numpy,
   pandas,
   pillow,
@@ -17,14 +18,14 @@
 }:
 buildPythonPackage rec {
   pname = "uxsim";
-  version = "1.7.2";
+  version = "1.7.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "toruseo";
     repo = "UXsim";
     tag = "v${version}";
-    hash = "sha256-5up44edivGWj0nQOOL3+lqjdOBBfxk01nFokG5ht+5Y=";
+    hash = "sha256-HmP1A053v0lToGztEEIP2x6BAGLPKxRQmYQNY9V7Qqg=";
   };
 
   patches = [ ./add-qt-plugin-path-to-env.patch ];
@@ -37,6 +38,7 @@ buildPythonPackage rec {
   propagatedBuildInputs = [
     dill
     matplotlib
+    networkx
     numpy
     pandas
     pillow
