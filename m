From: "Melody Renata" <me@lovingmelody.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aalib: fix build with clang 19
Date: Mon, 02 Jun 2025 05:40:26 +0000
Message-ID: <413138.patch.73bc76a830c8@nixpkgs.nixlore.dev>
In-Reply-To: <413138@nixpkgs.nixlore.dev>
References: <413138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413138/commits/73bc76a830c8a30bc2c056742b2d549d15e20044
X-GitHub-Login: LovingMelody
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* Modify `aalib.c` to include `stdlib.h`

fixes #334962
---
 pkgs/by-name/aa/aalib/clang.patch | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/aa/aalib/clang.patch b/pkgs/by-name/aa/aalib/clang.patch
index 5f8fa80f387d..2ed572a906f4 100644
--- a/pkgs/by-name/aa/aalib/clang.patch
+++ b/pkgs/by-name/aa/aalib/clang.patch
@@ -72,3 +72,11 @@ diff -ur a/src/aatest.c b/src/aatest.c
  #include "aalib.h"
  int main(int argc, char **argv)
  {
+diff -ur a/src/aalib.c b/src/aalib.c
+--- a/src/aalib.c   2001-04-26 10:37:31.000000000 -0400
++++ b/src/aalib.c   2025-06-02 00:52:04.119364652 -0400
+@@ -1,3 +1,4 @@
++#include <stdlib.h>
+ #include <stdio.h>
+ #include <string.h>
+ #include <malloc.h>
