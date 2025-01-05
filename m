From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.spacy: unpin numpy
Date: Sun, 05 Jan 2025 10:09:15 +0000
Message-ID: <371094.patch.80b772f24775@nixpkgs.nixlore.dev>
In-Reply-To: <371094@nixpkgs.nixlore.dev>
References: <371094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371094/commits/80b772f24775babde12243e1afef3501d7e20045
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/spacy/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/spacy/default.nix b/pkgs/development/python-modules/spacy/default.nix
index 990d8996d1b6..cbd02ae018a7 100644
--- a/pkgs/development/python-modules/spacy/default.nix
+++ b/pkgs/development/python-modules/spacy/default.nix
@@ -49,7 +49,9 @@ buildPythonPackage rec {
   };
 
   postPatch = ''
-    sed -i "/numpy/d" pyproject.toml
+    # unpin numpy, cannot use pythonRelaxDeps because it's in build-system
+    substituteInPlace pyproject.toml setup.cfg \
+      --replace-fail ",<2.1.0" ""
   '';
 
   build-system = [
