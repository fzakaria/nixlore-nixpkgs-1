From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] buildPython*: warn about deprecated argument stdenv
Date: Sat, 02 Dec 2023 21:47:30 +0000
Message-ID: <271762.patch.e05528c65f1c@nixpkgs.nixlore.dev>
In-Reply-To: <271762@nixpkgs.nixlore.dev>
References: <271762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271762/commits/e05528c65f1c1128e8269df0281560bbc88f0d20
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Nixpkgs >= 26.05 (or precisely, oldest supported release >= 25.11),
warn about the use of buildPython*'s deprecated argument `stdenv`.

Co-authored-by: Matt Sturgeon <matt@sturgeon.me.uk>
---
 .../interpreters/python/python-packages-base.nix            | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/python/python-packages-base.nix b/pkgs/development/interpreters/python/python-packages-base.nix
index 1c3b4d309523..19a46dc7ee74 100644
--- a/pkgs/development/interpreters/python/python-packages-base.nix
+++ b/pkgs/development/interpreters/python/python-packages-base.nix
@@ -50,8 +50,10 @@ let
     lib.setFunctionArgs (
       args:
       if !(lib.isFunction args) && (args ? stdenv) then
-        # TODO: warn that `args ? stdenv` is deprecated (once in-tree usage is migrated)
-        f.override { stdenv = args.stdenv; } args
+        lib.warnIf (lib.oldestSupportedReleaseIsAtLeast 2511) ''
+          Passing `stdenv` directly to `buildPythonPackage` or `buildPythonApplication` is deprecated. You should use their `.override` function instead, e.g:
+            buildPythonPackage.override { stdenv = customStdenv; } { }
+        '' (f.override { stdenv = args.stdenv; } args)
       else
         f args
     ) (removeAttrs (lib.functionArgs f) [ "stdenv" ])
