From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kohighlights: remove double wrapping, use pyproject = false
Date: Sat, 24 May 2025 13:27:03 +0000
Message-ID: <410518.patch.6e1ed5933625@nixpkgs.nixlore.dev>
In-Reply-To: <410518@nixpkgs.nixlore.dev>
References: <410518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410518/commits/6e1ed593362599e58bf4f2f7b7a22421c9ae2458
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 1ef83944095e8fbafbee45585e64bf6b0f0b39db)
---
 pkgs/by-name/ko/kohighlights/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ko/kohighlights/package.nix b/pkgs/by-name/ko/kohighlights/package.nix
index d121c6d3119b..59e0094288bf 100644
--- a/pkgs/by-name/ko/kohighlights/package.nix
+++ b/pkgs/by-name/ko/kohighlights/package.nix
@@ -13,6 +13,7 @@
 python3Packages.buildPythonApplication rec {
   pname = "kohighlights";
   version = "2.3.1.0";
+  pyproject = false; # manual install
 
   src = fetchFromGitHub {
     owner = "noembryo";
@@ -23,7 +24,6 @@ python3Packages.buildPythonApplication rec {
 
   dontWrapPythonPrograms = true;
   dontBuild = true;
-  format = "other";
 
   buildInputs =
     [
@@ -57,6 +57,8 @@ python3Packages.buildPythonApplication rec {
     })
   ];
 
+  dontWrapQtApps = true;
+
   installPhase = ''
     runHook preInstall
 
@@ -65,7 +67,8 @@ python3Packages.buildPythonApplication rec {
     cp -r * $out/share/KoHighlights
     makeWrapper ${python3.interpreter} $out/bin/KoHighlights \
       --add-flags "$out/share/KoHighlights/main.py" \
-      --set PYTHONPATH "${python3Packages.makePythonPath dependencies}"
+      --set PYTHONPATH "${python3Packages.makePythonPath dependencies}" \
+      ''${qtWrapperArgs[@]}
 
     runHook postInstall
   '';
