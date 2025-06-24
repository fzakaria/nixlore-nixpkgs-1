From: "Rajwol Chapagain" <99879861+RajwolChapagain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] Reduce with scope in meta attribute set
Date: Tue, 24 Jun 2025 16:27:44 +0000
Message-ID: <419611.patch.6d3365f23455@nixpkgs.nixlore.dev>
In-Reply-To: <419611@nixpkgs.nixlore.dev>
References: <419611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419611/commits/6d3365f234556a3e31c36097a8bf50be4f95442a
X-GitHub-Login: RajwolChapagain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Acid Bong <acidbong@tilde.club>
---
 pkgs/development/python-modules/google-adk/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/google-adk/default.nix b/pkgs/development/python-modules/google-adk/default.nix
index d37d58061a3c..0d2fcea5ac1d 100644
--- a/pkgs/development/python-modules/google-adk/default.nix
+++ b/pkgs/development/python-modules/google-adk/default.nix
@@ -107,10 +107,10 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "google.adk" ];
 
-  meta = with lib; {
+  meta = {
     description = "An open-source, Python toolkit for building, evaluating, and deploying sophisticated AI agents.";
     homepage = "https://github.com/google/adk-python";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ RajwolChapagain ];
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ RajwolChapagain ];
   };
 }
