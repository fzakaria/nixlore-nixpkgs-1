From: "Philipp Arras" <c@philipp-arras.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/32] python3Packages.nifty8: 8.5.2 -> 8.5.4
Date: Fri, 03 Jan 2025 10:28:30 +0000
Message-ID: <370551.patch.8c98f9da9ef7@nixpkgs.nixlore.dev>
In-Reply-To: <370551@nixpkgs.nixlore.dev>
References: <370551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370551/commits/8c98f9da9ef797694c6dc1cc800c9a34c7e048dc
X-GitHub-Login: priegger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/nifty8/default.nix | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/nifty8/default.nix b/pkgs/development/python-modules/nifty8/default.nix
index 70e9140123db..9e816b01b7fb 100644
--- a/pkgs/development/python-modules/nifty8/default.nix
+++ b/pkgs/development/python-modules/nifty8/default.nix
@@ -27,15 +27,15 @@
 
 buildPythonPackage rec {
   pname = "nifty8";
-  version = "8.5.2";
+  version = "8.5.4";
   pyproject = true;
 
   src = fetchFromGitLab {
     domain = "gitlab.mpcdf.mpg.de";
     owner = "ift";
     repo = "nifty";
-    rev = "v${version}";
-    hash = "sha256-EWsJX+iqKOhQXEWlQfYUiPYqyfOfrwLtbI+DVn7vCQI=";
+    tag = "v${version}";
+    hash = "sha256-Q42ZhQ/T8JmkG75BexevbvVKQqfDmMG6+oTYR0Ze718=";
   };
 
   build-system = [ setuptools ];
@@ -76,7 +76,15 @@ buildPythonPackage rec {
 
   meta = {
     homepage = "https://gitlab.mpcdf.mpg.de/ift/nifty";
+    changelog = "https://gitlab.mpcdf.mpg.de/ift/nifty/-/blob/${src.tag}/ChangeLog.md";
     description = "Bayesian Imaging library for high-dimensional posteriors";
+    longDescription = ''
+      NIFTy, "Numerical Information Field Theory", is a Bayesian imaging library.
+      It is designed to infer the million to billion dimensional posterior
+      distribution in the image space from noisy input data.  At the core of
+      NIFTy lies a set of powerful Gaussian Process (GP) models and accurate
+      Variational Inference (VI) algorithms.
+    '';
     license = lib.licenses.gpl3;
     maintainers = with lib.maintainers; [ parras ];
   };
