From: "Reno Dakota" <paparodeo@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 33/73] rapidjson: disable tests which fail to compile
Date: Thu, 07 Nov 2024 00:02:24 +0000
Message-ID: <354107.patch.8f5c55067c4e@nixpkgs.nixlore.dev>
In-Reply-To: <354107@nixpkgs.nixlore.dev>
References: <354107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354107/commits/8f5c55067c4e6477a05c98e22ae0d326075b375d
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

disable two tests which fail to compile on clang-19 due to trying to use
an unsigned type for which a std::char_traits does not exits.
---
 .../char_traits-clang-19-errors.diff          | 22 +++++++++++++++++++
 pkgs/by-name/ra/rapidjson/package.nix         |  4 ++++
 2 files changed, 26 insertions(+)
 create mode 100644 pkgs/by-name/ra/rapidjson/char_traits-clang-19-errors.diff

diff --git a/pkgs/by-name/ra/rapidjson/char_traits-clang-19-errors.diff b/pkgs/by-name/ra/rapidjson/char_traits-clang-19-errors.diff
new file mode 100644
index 000000000000..c057b3c1ec6a
--- /dev/null
+++ b/pkgs/by-name/ra/rapidjson/char_traits-clang-19-errors.diff
@@ -0,0 +1,22 @@
+diff --git a/test/unittest/writertest.cpp b/test/unittest/writertest.cpp
+index 4c24121..66c9087 100644
+--- a/test/unittest/writertest.cpp
++++ b/test/unittest/writertest.cpp
+@@ -386,6 +386,9 @@ TEST(Writer, InvalidEncoding) {
+         writer.EndArray();
+     }
+ 
++
++    // does not compile on clang-19
++#if 0
+     // Fail in encoding
+     {
+         StringBuffer buffer;
+@@ -401,6 +404,7 @@ TEST(Writer, InvalidEncoding) {
+         static const UTF32<>::Ch s[] = { 0x110000, 0 }; // Out of U+0000 to U+10FFFF
+         EXPECT_FALSE(writer.String(s));
+     }
++#endif
+ }
+ 
+ TEST(Writer, ValidateEncoding) {
diff --git a/pkgs/by-name/ra/rapidjson/package.nix b/pkgs/by-name/ra/rapidjson/package.nix
index 09707dc75b9a..887beaa63051 100644
--- a/pkgs/by-name/ra/rapidjson/package.nix
+++ b/pkgs/by-name/ra/rapidjson/package.nix
@@ -29,6 +29,10 @@ stdenv.mkDerivation (finalAttrs: {
     ./use-nixpkgs-gtest.patch
     # https://github.com/Tencent/rapidjson/issues/2214
     ./suppress-valgrind-failures.patch
+
+    # disable tests which don't build on clang-19
+    # https://github.com/Tencent/rapidjson/issues/2318
+    ./char_traits-clang-19-errors.diff
   ];
 
   postPatch = ''
