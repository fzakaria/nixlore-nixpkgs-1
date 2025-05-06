From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/59] python3Packages.latex2mathml: clean up meta
Date: Tue, 06 May 2025 04:49:09 +0000
Message-ID: <404557.patch.49e8a93af338@nixpkgs.nixlore.dev>
In-Reply-To: <404557@nixpkgs.nixlore.dev>
References: <404557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404557/commits/49e8a93af338e839cca557510a065f569b93db2d
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/latex2mathml/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/latex2mathml/default.nix b/pkgs/development/python-modules/latex2mathml/default.nix
index a7efb6665205..bbc45d55b25c 100644
--- a/pkgs/development/python-modules/latex2mathml/default.nix
+++ b/pkgs/development/python-modules/latex2mathml/default.nix
@@ -38,12 +38,12 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "latex2mathml" ];
 
-  meta = with lib; {
+  meta = {
     description = "Pure Python library for LaTeX to MathML conversion";
     homepage = "https://github.com/roniemartinez/latex2mathml";
-    changelog = "https://github.com/roniemartinez/latex2mathml/releases/tag/${version}";
-    license = licenses.mit;
+    changelog = "https://github.com/roniemartinez/latex2mathml/releases/tag/${src.tag}";
+    license = lib.licenses.mit;
     mainProgram = "latex2mathml";
-    maintainers = with maintainers; [ sfrijters ];
+    maintainers = with lib.maintainers; [ sfrijters ];
   };
 }
