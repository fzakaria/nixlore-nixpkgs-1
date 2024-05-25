From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glew110: fix cross compiling
Date: Sat, 25 May 2024 14:53:38 +0000
Message-ID: <314452.r2079046023@nixpkgs.nixlore.dev>
In-Reply-To: <314452@nixpkgs.nixlore.dev>
References: <314452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314452#pullrequestreview-2079046023
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Instead of patching we can simply do:
```diff
--- a/pkgs/development/libraries/glew/1.10.nix
+++ b/pkgs/development/libraries/glew/1.10.nix
@@ -40,6 +40,8 @@ stdenv.mkDerivation (finalAttrs: {

   makeFlags = [
     "SYSTEM=${if stdenv.hostPlatform.isMinGW then "mingw" else stdenv.hostPlatform.parsed.kernel.name}"
+    "CC:=$(CC)"
+    "LD:=$(CC)"
   ];

   passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
```
