From: "Nicodemus Paradiso" <nicodemus26@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] Adopt proposed variable names
Date: Wed, 21 May 2025 21:58:39 +0000
Message-ID: <409562.patch.09e71332188e@nixpkgs.nixlore.dev>
In-Reply-To: <409562@nixpkgs.nixlore.dev>
References: <409562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409562/commits/09e71332188ec9cd3f037602c7922d22ee3e730a
X-GitHub-Login: nicodemus26
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/niimprint/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ni/niimprint/package.nix b/pkgs/by-name/ni/niimprint/package.nix
index dbfb78661a66..573ae5fadc8e 100644
--- a/pkgs/by-name/ni/niimprint/package.nix
+++ b/pkgs/by-name/ni/niimprint/package.nix
@@ -22,11 +22,11 @@ python3.pkgs.buildPythonPackage rec {
       --replace 'pillow = "^10.1.0"' 'pillow = ">=10.1.0"'
   '';
 
-  nativeBuildInputs = with python3.pkgs; [
+  build-system = with python3.pkgs; [
     poetry-core
   ];
 
-  propagatedBuildInputs = with python3.pkgs; [
+  dependencies = with python3.pkgs; [
     pillow
     pyserial
     click
@@ -38,7 +38,7 @@ python3.pkgs.buildPythonPackage rec {
   postInstall = ''
     mkdir -p $out/bin
     makeWrapper ${python3.interpreter} $out/bin/niimprint \
-      --prefix PYTHONPATH : ${python3.pkgs.makePythonPath propagatedBuildInputs}:$out/${python3.sitePackages} \
+      --prefix PYTHONPATH : ${python3.pkgs.makePythonPath dependencies}:$out/${python3.sitePackages} \
       --add-flags "-m niimprint"
   '';
 
