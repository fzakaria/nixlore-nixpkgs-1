From: "Vinny Meller" <vinnymeller@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.uxsim: 1.7.2 -> 1.7.6
Date: Tue, 06 May 2025 20:23:49 +0000
Message-ID: <404742.patch.2c8c8041f3e7@nixpkgs.nixlore.dev>
In-Reply-To: <404742@nixpkgs.nixlore.dev>
References: <404742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404742/commits/2c8c8041f3e77a58c690ef17fe009333cf4f3b55
X-GitHub-Login: vinnymeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/uxsim/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/uxsim/default.nix b/pkgs/development/python-modules/uxsim/default.nix
index 345d78df0aeb..9476e846c276 100644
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
+  version = "1.7.6";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "toruseo";
     repo = "UXsim";
     tag = "v${version}";
-    hash = "sha256-5up44edivGWj0nQOOL3+lqjdOBBfxk01nFokG5ht+5Y=";
+    hash = "sha256-YkH4ODdk8BUTMIcAk9jTFYSHdhD31B6kc4J9sxhRiZg=";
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
