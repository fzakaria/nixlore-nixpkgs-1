From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] makePythonWriter: add doCheck toggle
Date: Wed, 21 Aug 2024 17:17:59 +0000
Message-ID: <336368.patch.f03b7856a6cf@nixpkgs.nixlore.dev>
In-Reply-To: <336368@nixpkgs.nixlore.dev>
References: <336368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336368/commits/f03b7856a6cfc78bf4bdf4f06cac1830084acecf
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/writers/scripts.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/writers/scripts.nix b/pkgs/build-support/writers/scripts.nix
index 86175d2e636c..9cdf9616f0e5 100644
--- a/pkgs/build-support/writers/scripts.nix
+++ b/pkgs/build-support/writers/scripts.nix
@@ -717,6 +717,7 @@ rec {
     {
       libraries ? [ ],
       flakeIgnore ? [ ],
+      doCheck ? true,
       ...
     }@args:
     let
@@ -728,6 +729,7 @@ rec {
       (builtins.removeAttrs args [
         "libraries"
         "flakeIgnore"
+        "doCheck"
       ])
       // {
         interpreter =
@@ -735,7 +737,7 @@ rec {
             if libraries == [ ] then python.interpreter else (python.withPackages (ps: libraries)).interpreter
           else
             python.interpreter;
-        check = optionalString python.isPy3k (
+        check = optionalString (python.isPy3k && doCheck) (
           writeDash "pythoncheck.sh" ''
             exec ${buildPythonPackages.flake8}/bin/flake8 --show-source ${ignoreAttribute} "$1"
           ''
