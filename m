From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnum4: 1.4.19 -> 1.4.20 (take 2)
Date: Wed, 18 Jun 2025 07:50:21 +0000
Message-ID: <417460.c2983083135@nixpkgs.nixlore.dev>
In-Reply-To: <417460@nixpkgs.nixlore.dev>
References: <417460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417460#issuecomment-2983083135
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pushed `finalAttrs` suggested changes as a separate commit as:

```diff
--- a/pkgs/by-name/gn/gnum4/package.nix
+++ b/pkgs/by-name/gn/gnum4/package.nix
@@ -9,12 +9,12 @@
 # cgit) that are needed here should be included directly in Nixpkgs as
 # files.

-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "gnum4";
   version = "1.4.20";

   src = fetchurl {
-    url = "mirror://gnu/m4/m4-${version}.tar.bz2";
+    url = "mirror://gnu/m4/m4-${finalAttrs.version}.tar.bz2";
     hash = "sha256-rGmJ7l0q7YFzl4BjDMLOCX4qZUb+uWpKVNs31GoUUuQ=";
   };

@@ -68,4 +68,4 @@ stdenv.mkDerivation rec {
     platforms = lib.platforms.unix ++ lib.platforms.windows;
   };

-}
+})
```
