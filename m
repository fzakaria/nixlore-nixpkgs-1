From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] granian: init at 1.5.2
Date: Sat, 07 Sep 2024 08:57:21 +0000
Message-ID: <337746.c2335123556@nixpkgs.nixlore.dev>
In-Reply-To: <337746@nixpkgs.nixlore.dev>
References: <337746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337746#issuecomment-2335123556
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just confirmed that adding `libiconv` to `buildInputs` fixes the issue on Darwin:

``` patch
--- package.nix
+++ package.nix
@@ -1,7 +1,9 @@
 {
   lib,
+  stdenv,
   fetchFromGitHub,
   rustPlatform,
+  libiconv,
   python3Packages,
 }:
 
@@ -29,6 +31,10 @@ python3Packages.buildPythonApplication rec {
     maturinBuildHook
   ];
 
+  buildInputs = lib.optionals stdenv.isDarwin [
+    libiconv
+  ];
+
   dependencies = [
     python3Packages.uvloop
     python3Packages.click
```
