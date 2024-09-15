From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] thonny: derivation cleanup
Date: Sun, 15 Sep 2024 07:01:13 +0000
Message-ID: <341989.patch.6cf7d32a3657@nixpkgs.nixlore.dev>
In-Reply-To: <341989@nixpkgs.nixlore.dev>
References: <341989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341989/commits/6cf7d32a365794f382edfa5fcd7a7181a605bc9e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/th/thonny/package.nix | 14 +++++---------
 1 file changed, 5 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/th/thonny/package.nix b/pkgs/by-name/th/thonny/package.nix
index a3448dacf3ef..91c40a3c7b3c 100644
--- a/pkgs/by-name/th/thonny/package.nix
+++ b/pkgs/by-name/th/thonny/package.nix
@@ -37,7 +37,7 @@ buildPythonApplication rec {
     })
   ];
 
-  propagatedBuildInputs =
+  dependencies =
     with python3.pkgs;
     (
       [
@@ -56,10 +56,6 @@ buildPythonApplication rec {
       ]
     );
 
-  preInstall = ''
-    export HOME=$(mktemp -d)
-  '';
-
   preFixup = ''
     wrapProgram "$out/bin/thonny" \
        --prefix PYTHONPATH : $PYTHONPATH:$(toPythonPath ${python3.pkgs.jedi})
@@ -72,7 +68,7 @@ buildPythonApplication rec {
   # Tests need a DISPLAY
   doCheck = false;
 
-  meta = with lib; {
+  meta = {
     description = "Python IDE for beginners";
     longDescription = ''
       Thonny is a Python IDE for beginners. It supports different ways
@@ -81,9 +77,9 @@ buildPythonApplication rec {
       for explaining the concepts of references and heap.
     '';
     homepage = "https://www.thonny.org/";
-    license = licenses.mit;
-    maintainers = with maintainers; [ leenaars ];
-    platforms = platforms.unix;
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ leenaars ];
+    platforms = lib.platforms.unix;
     mainProgram = "thonny";
   };
 }
