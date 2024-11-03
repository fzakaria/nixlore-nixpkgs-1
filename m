From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vte: 0.78.0 -> 0.78.1, fix darwin build
Date: Sun, 03 Nov 2024 11:11:39 +0000
Message-ID: <353204.c2453387694@nixpkgs.nixlore.dev>
In-Reply-To: <353204@nixpkgs.nixlore.dev>
References: <353204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353204#issuecomment-2453387694
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Putting the right patches behind the same conditional fixes the build for both systems. See diff:
```diff
diff --git a/pkgs/development/libraries/vte/default.nix b/pkgs/development/libraries/vte/default.nix
index 23c8529457f9..31791c9cec67 100644
--- a/pkgs/development/libraries/vte/default.nix
+++ b/pkgs/development/libraries/vte/default.nix
@@ -62,6 +62,14 @@ stdenv.mkDerivation (finalAttrs: {
       url = "https://gitlab.gnome.org/GNOME/vte/-/commit/c90b078ecf4382458a9af44d765d710eb46b0453.patch";
       hash = "sha256-S7SHYBq309DLDOBGTFmUTUpsICl3mgMDb2RpYxy+o64=";
     })
+    # tests: Remove excessive constexpr
+    # https://gitlab.gnome.org/GNOME/vte/-/issues/2819
+    (fetchpatch {
+      name = "0004-tests-Remove-excessive-constrexpr.patch";
+      url = "https://gitlab.gnome.org/GNOME/vte/-/commit/c8838779d5f8c0e03411cef9775cd8f5a10a6204.patch";
+      hash = "sha256-zF+tDAzllhbts5pO4Uo2DgzPxVunNmf42jWOgWJO3MI=";
+    })
+  ] ++ lib.optionals stdenv.cc.isClang [
     # build: Add fast_float dependency
     # https://gitlab.gnome.org/GNOME/vte/-/issues/2823
     (fetchpatch {
@@ -79,13 +87,6 @@ stdenv.mkDerivation (finalAttrs: {
       url = "https://gitlab.gnome.org/GNOME/vte/-/commit/d09330585e648b5c9991dffab4a06d1f127bf916.patch";
       hash = "sha256-YGVXt2VojljYgTcmahQ2YEZGEysyUSwk+snQfoipJ+E=";
     })
-    # tests: Remove excessive constexpr
-    # https://gitlab.gnome.org/GNOME/vte/-/issues/2819
-    (fetchpatch {
-      name = "0004-tests-Remove-excessive-constrexpr.patch";
-      url = "https://gitlab.gnome.org/GNOME/vte/-/commit/c8838779d5f8c0e03411cef9775cd8f5a10a6204.patch";
-      hash = "sha256-zF+tDAzllhbts5pO4Uo2DgzPxVunNmf42jWOgWJO3MI=";
-    })
   ];

   nativeBuildInputs = [
``` 

(This puts 
```
(fetchpatch {
  name = "0003-build-Add-fast_float-dependency.patch";
  url = "https://gitlab.gnome.org/GNOME/vte/-/commit/f6095fca4d1baf950817e7010e6f1e7c313b9e2e.patch";
  hash = "sha256-EL9PPiI5pDJOXf4Ck4nkRte/jHx/QWbxkjDFRSsp+so=";
})
(fetchpatch {
  name = "0003-widget-termprops-Use-fast_float.patch";
  url = "https://gitlab.gnome.org/GNOME/vte/-/commit/6c2761f51a0400772f443f12ea23a75576e195d3.patch";
  hash = "sha256-jjM9bhl8EhtylUIQ2nMSNX3ugnkZQP/2POvSUDW0LM0=";
})
(fetchpatch {
  name = "0003-build-Use-correct-path-to-include-fast_float.h.patch";
  url = "https://gitlab.gnome.org/GNOME/vte/-/commit/d09330585e648b5c9991dffab4a06d1f127bf916.patch";
  hash = "sha256-YGVXt2VojljYgTcmahQ2YEZGEysyUSwk+snQfoipJ+E=";
})
```
behind `lib.optionals stdenv.cc.isClang` )
