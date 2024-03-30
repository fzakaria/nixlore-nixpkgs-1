From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rocmPackages_{5,6}.miopen: fix test builds by linking gtest
Date: Sat, 30 Mar 2024 22:22:47 +0000
Message-ID: <300079.r1970064524@nixpkgs.nixlore.dev>
In-Reply-To: <300079@nixpkgs.nixlore.dev>
References: <300079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300079#pullrequestreview-1970064524
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I would approve this with the following changes:

```diff
diff --git a/pkgs/development/rocm-modules/5/miopen/default.nix b/pkgs/development/rocm-modules/5/miopen/default.nix
index 9575a688706a..1c072ef1a304 100644
--- a/pkgs/development/rocm-modules/5/miopen/default.nix
+++ b/pkgs/development/rocm-modules/5/miopen/default.nix
@@ -192,7 +192,7 @@ in stdenv.mkDerivation (finalAttrs: {
       --replace "include(googletest)" ""
 
     substituteInPlace test/gtest/CMakeLists.txt \
-      --replace-fail "gtest_main" "${gtest}/lib/libgtest.so ${gtest}/lib/libgtest_main.so"
+      --replace-fail " gtest_main " " ${gtest}/lib/libgtest.so ${gtest}/lib/libgtest_main.so "
 
     ln -sf ${gfx900} src/kernels/gfx900.kdb
     ln -sf ${gfx906} src/kernels/gfx906.kdb
diff --git a/pkgs/development/rocm-modules/6/miopen/default.nix b/pkgs/development/rocm-modules/6/miopen/default.nix
index 3b40a14ec427..09bcf1042953 100644
--- a/pkgs/development/rocm-modules/6/miopen/default.nix
+++ b/pkgs/development/rocm-modules/6/miopen/default.nix
@@ -187,7 +187,7 @@ in stdenv.mkDerivation (finalAttrs: {
       --replace "include(googletest)" ""
 
     substituteInPlace test/gtest/CMakeLists.txt \
-      --replace-fail "gtest_main" "${gtest}/lib/libgtest.so ${gtest}/lib/libgtest_main.so"
+      --replace-fail " gtest_main " " ${gtest}/lib/libgtest.so ${gtest}/lib/libgtest_main.so "
 
     ln -sf ${gfx900} src/kernels/gfx900.kdb
     ln -sf ${gfx906} src/kernels/gfx906.kdb
```

If you prefer only adding the leading spaces that would also be fine with me.
