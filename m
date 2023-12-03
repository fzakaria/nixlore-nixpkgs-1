From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/12] buildPython*: warn against passing `stdenv` as a `buildPython*` attr
Date: Sun, 03 Dec 2023 23:25:08 +0000
Message-ID: <271947.patch.328c00d14ed5@nixpkgs.nixlore.dev>
In-Reply-To: <271947@nixpkgs.nixlore.dev>
References: <271947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271947/commits/328c00d14ed56a54ba984456854b483759c08a91
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Guide users to use `buildPython*.override` to customize stdenv
instead of `buildPython*`
with a warning message.

Users can remedy the warning
by using an overridden versi,on of `buildPython*`.
---
 .../interpreters/python/python-packages-base.nix  | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/python/python-packages-base.nix b/pkgs/development/interpreters/python/python-packages-base.nix
index 822cedd8bdf2..cc03f74ee1e3 100644
--- a/pkgs/development/interpreters/python/python-packages-base.nix
+++ b/pkgs/development/interpreters/python/python-packages-base.nix
@@ -48,12 +48,25 @@ let
     lib.setFunctionArgs (
       args:
       if !(lib.isFunction args) && (args ? stdenv) then
-        f.override { stdenv = args.stdenv; } args
+        let
+          pos = builtins.unsafeGetAttrPos "stdenv" args;
+          deprecate = lib.warn "${toString pos.file}:${toString pos.line}:${toString pos.column}: Passing argument stdenv into buildPython* is deprecated. Pass into buildPython*.override instead.";
+        in
+        f.override {
+          stdenv = args.stdenv // {
+            mkDerivation = fpArgs: (args.stdenv.mkDerivation fpArgs).overrideAttrs (previousAttrs: {
+              name = deprecate previousAttrs.name;
+            });
+          };
+        } args
       else
         f args
     ) (removeAttrs (lib.functionArgs f) [ "stdenv" ])
     // {
       # Intentionally drop the effect of overrideStdenvCompat when calling `buildPython*.override`.
+      # Users can therefore remedy the warning caused by upstream projects
+      # using `buildPythonPackageCustom.override { /* stdenv = ...; */ }`
+      # or `custom-package.override (previousAttrs: { buildPythonPackage = previousAttrs.buildPythonPackage.override { /* stdenv = ...; */ }; })`
       inherit (f) override;
     };
 
