From: "aszlig" <aszlig@nix.build>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netrw: Fix including {stdlib,stdio,string}.h
Date: Mon, 27 Jan 2025 19:06:13 +0000
Message-ID: <377384.patch.08b10534d3d8@nixpkgs.nixlore.dev>
In-Reply-To: <377384@nixpkgs.nixlore.dev>
References: <377384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377384/commits/08b10534d3d8c7b16619112c292d6c6c3f3b5eab
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With GCC 14 it is no longer possible to call a function that has not
been declared and thus we get build errors like these:

  netread.c:69:5: error: implicit declaration of function 'fprintf'
  netread.c:89:5: error: implicit declaration of function 'exit'
  ../version.h:37:9: error: implicit declaration of function 'puts'

Instead of ignoring this error, I looked around in the netrw code and
found that there is a STDC_HEADERS preprocessor variable that makes sure
that those includes are explicit.

The configure script confusingly calls the check "ANSI C header files",
so I made sure that the STDC_HEADERS variable really only adds
"#include" directives.

Signed-off-by: aszlig <aszlig@nix.build>
(cherry picked from commit 13a1b39da68b9881bb24412f66968a151bf9f1b7)
---
 pkgs/by-name/ne/netrw/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ne/netrw/package.nix b/pkgs/by-name/ne/netrw/package.nix
index 4d89650f29ef..0c2f072f190d 100644
--- a/pkgs/by-name/ne/netrw/package.nix
+++ b/pkgs/by-name/ne/netrw/package.nix
@@ -15,6 +15,9 @@ stdenv.mkDerivation rec {
   version = "1.3.2";
 
   configureFlags = [
+    # This is to add "#include" directives for stdlib.h, stdio.h and string.h.
+    "ac_cv_header_stdc=yes"
+
     "--with-checksum=${checksumType}"
   ];
 
