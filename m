From: "detroyejr" <detroyejr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quarto: 1.6.43 -> 1.7.29
Date: Fri, 02 May 2025 16:25:02 +0000
Message-ID: <403350.c2847627251@nixpkgs.nixlore.dev>
In-Reply-To: <403350@nixpkgs.nixlore.dev>
References: <403350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403350#issuecomment-2847627251
X-GitHub-Login: detroyejr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested 2 previous cases where we've had compatibility issues rendering html and pdf documents and everything looks good there.

Last suggestion: could we maybe fix `passthru.tests` (`nix-build -A quarto.tests`). Adding `which` to `nativeBuildInputs` might also address https://github.com/NixOS/nixpkgs/issues/393246.

```patch
diff --git a/pkgs/development/libraries/quarto/default.nix b/pkgs/development/libraries/quarto/default.nix
index 553fb83991f..d830b8df727 100644
--- a/pkgs/development/libraries/quarto/default.nix
+++ b/pkgs/development/libraries/quarto/default.nix
@@ -16,6 +16,7 @@
   quarto,
   extraPythonPackages ? ps: [ ],
   sysctl,
+  which,
 }:
 stdenv.mkDerivation (final: {
   pname = "quarto";
@@ -32,6 +33,7 @@ stdenv.mkDerivation (final: {

   nativeBuildInputs = [
     makeWrapper
+    which
   ];

   dontStrip = true;
@@ -81,7 +83,7 @@ stdenv.mkDerivation (final: {
     quarto-check =
       runCommand "quarto-check"
         {
-          nativeBuildInputs = lib.optionals stdenv.hostPlatform.isDarwin [ sysctl ];
+          nativeBuildInputs = [ which ] ++ lib.optionals stdenv.hostPlatform.isDarwin [ sysctl ];
         }
         ''
           export HOME="$(mktemp -d)"
```
