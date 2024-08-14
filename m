From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libs3: fix cross compilation, pkgs/by-name migration
Date: Wed, 14 Aug 2024 19:29:44 +0000
Message-ID: <334233.r2239028920@nixpkgs.nixlore.dev>
In-Reply-To: <334233@nixpkgs.nixlore.dev>
References: <334233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334233#pullrequestreview-2239028920
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A proper, upstream-able fix would be:

```diff
--- a/pkgs/by-name/li/libs3/package.nix
+++ b/pkgs/by-name/li/libs3/package.nix
@@ -3,6 +3,7 @@
   fetchFromGitHub,
   fetchpatch,
   lib,
+  pkg-config,
   libxml2,
   stdenv,
 }:
@@ -26,14 +27,17 @@ stdenv.mkDerivation {
     })
   ];

+  postPatch = ''
+    substituteInPlace GNUmakefile \
+      --replace-fail curl-config "$PKG_CONFIG libcurl" \
+      --replace-fail xml2-config "$PKG_CONFIG libxml-2.0"
+  '';
+
   makeFlags = [ "DESTDIR=${placeholder "out"}" ];

   strictDeps = true;

-  nativeBuildInputs = [
-    curl
-    libxml2.dev
-  ];
+  nativeBuildInputs = [ pkg-config ];

   buildInputs = [
     curl
```
