From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Excessive CPU/Memory utilization evaluating cross-compiled packages causing OOMs during evaluation
Date: Wed, 11 Sep 2024 19:10:36 +0000
Message-ID: <338231.c2344490553@nixpkgs.nixlore.dev>
In-Reply-To: <338231@nixpkgs.nixlore.dev>
References: <338231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338231#issuecomment-2344490553
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The cause is the override function introduced in https://github.com/NixOS/nixpkgs/pull/169475. Bypassing it makes cross evals of python apps much cheaper.

```patch
diff --git a/pkgs/development/interpreters/python/cpython/default.nix b/pkgs/development/interpreters/python/cpython/default.nix
index 56e0be3ea59c..4002c7b619bd 100644
--- a/pkgs/development/interpreters/python/cpython/default.nix
+++ b/pkgs/development/interpreters/python/cpython/default.nix
@@ -132,7 +132,7 @@ let
     # When we override the interpreter we also need to override the spliced versions of the interpreter
     # bluez is excluded manually to break an infinite recursion.
     inputs' = lib.filterAttrs (n: v: n != "bluez" && n != "passthruFun" && ! lib.isDerivation v) inputs;
-    override = attr: let python = attr.override (inputs' // { self = python; }); in python;
+    override = attr: attr
   in passthruFun rec {
     inherit self sourceVersion packageOverrides;
     implementation = "cpython";
