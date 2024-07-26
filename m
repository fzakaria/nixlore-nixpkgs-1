From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: `python312Packages.ufmt` on macOS
Date: Fri, 26 Jul 2024 21:36:27 +0000
Message-ID: <330094.c2253540903@nixpkgs.nixlore.dev>
In-Reply-To: <330094@nixpkgs.nixlore.dev>
References: <330094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330094#issuecomment-2253540903
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For some reason, `pkgs.libiconv` isn't being added to the dependencies [like it should](https://github.com/NixOS/nixpkgs/blob/4a8e77c70685d5bb20aaafe1422888e33b4ae9f2/pkgs/development/compilers/rust/rustc.nix#L244). No idea why.

This is `buildInputs`, not `propagatedBuildInputs`.

Maybe this is the easiest fix (confirmed it works for me)? What do you think @fabaff? `ruff-api` is your package:

``` patch
diff --git a/pkgs/development/python-modules/ruff-api/default.nix b/pkgs/development/python-modules/ruff-api/default.nix
index 43170c431214..434e1cbdbfb6 100644
--- a/pkgs/development/python-modules/ruff-api/default.nix
+++ b/pkgs/development/python-modules/ruff-api/default.nix
@@ -10,6 +10,7 @@
   rustPlatform,
   ufmt,
   usort,
+  libiconv,
 }:
 
 buildPythonPackage rec {
@@ -43,6 +44,7 @@ buildPythonPackage rec {
   buildInputs = lib.optionals stdenv.isDarwin [
     darwin.apple_sdk.frameworks.CoreFoundation
     darwin.apple_sdk.frameworks.CoreServices
+    libiconv
   ];
 
   # Tests have issues at the moment, check with next update
```
