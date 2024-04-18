From: "Josh Hoffer" <jhoffer@anduril.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] makePythonWriter: allow providing function for libraries
Date: Thu, 18 Apr 2024 22:57:38 +0000
Message-ID: <305163.patch.718d2287b085@nixpkgs.nixlore.dev>
In-Reply-To: <305163@nixpkgs.nixlore.dev>
References: <305163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305163/commits/718d2287b08534398184fa2107744c81b8fe23ae
X-GitHub-Login: Princemachiavelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/writers/scripts.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/writers/scripts.nix b/pkgs/build-support/writers/scripts.nix
index 81a88391f324..7c22f0b22e98 100644
--- a/pkgs/build-support/writers/scripts.nix
+++ b/pkgs/build-support/writers/scripts.nix
@@ -927,7 +927,12 @@ rec {
       // {
         interpreter =
           if pythonPackages != pkgs.pypy2Packages || pythonPackages != pkgs.pypy3Packages then
-            if libraries == [ ] then python.interpreter else (python.withPackages (ps: libraries)).interpreter
+            if libraries == [ ] then
+              python.interpreter
+            else if (lib.isFunction libraries) then
+              (python.withPackages (ps: libraries ps)).interpreter
+            else
+              (python.withPackages (ps: libraries)).interpreter
           else
             python.interpreter;
         check = optionalString (python.isPy3k && doCheck) (
