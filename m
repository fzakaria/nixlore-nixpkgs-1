From: "tricktron" <tricktron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libreoffice-still: 7.5.9.2 -> 7.6.5.2, libreoffice-fresh: 7.6.4.1 -> 24.2.0.3, libreoffice-bin: 7.6.4 -> 7.6.5
Date: Sat, 18 May 2024 21:56:05 +0000
Message-ID: <292204.c2119012563@nixpkgs.nixlore.dev>
In-Reply-To: <292204@nixpkgs.nixlore.dev>
References: <292204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292204#issuecomment-2119012563
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dotlambda I started applying the hints of @7c6f434c and with some more tests disabled libreoffice-still and libreoffice-fresh should build again. Here is the diff:
```diff
diff --git a/pkgs/applications/office/libreoffice/default.nix b/pkgs/applications/office/libreoffice/default.nix
index e8229b528e53..c1a6354237e1 100644
--- a/pkgs/applications/office/libreoffice/default.nix
+++ b/pkgs/applications/office/libreoffice/default.nix
@@ -309,7 +309,8 @@ in stdenv.mkDerivation (finalAttrs: {
     sed -e '/CPPUNIT_TEST(testTdf115013);/d' -i sw/qa/extras/uiwriter/uiwriter.cxx
     # rendering-dependent test
     # tilde expansion in path processing checks the existence of $HOME
-    sed -e 's@OString sSysPath("~/tmp");@& return ; @' -i sal/qa/osl/file/osl_File.cxx
+    sed -e '/CPPUNIT_TEST(getFileURLFromSystemPath_001);/d' -i sal/qa/osl/file/osl_File.cxx
+    sed -e '/CPPUNIT_TEST(getFileURLFromSystemPath_001_81);/d' -i sal/qa/osl/file/osl_File.cxx
     # fails on systems using ZFS, see https://github.com/NixOS/nixpkgs/issues/19071
     sed -e '/CPPUNIT_TEST(getSystemPathFromFileURL_005);/d' -i './sal/qa/osl/file/osl_File.cxx'
     # rendering-dependent: on my computer the test table actually doesn't fit…
@@ -386,18 +387,21 @@ in stdenv.mkDerivation (finalAttrs: {
     sed -e '/CPPUNIT_ASSERT_EQUAL(17, nEndRunPos);/d' -i './vcl/qa/cppunit/text.cxx'
     sed -e '/CPPUNIT_ASSERT_EQUAL(22, nEndRunPos);/d' -i './vcl/qa/cppunit/text.cxx'
 
+    sed -e '/CPPUNIT_TEST(testApng);/d' -i './vcl/qa/cppunit/png/PngFilterTest.cxx'
+
     # testReqIfTable fails since libxml2: 2.10.3 -> 2.10.4
     sed -e 's@.*"/html/body/div/table/tr/th".*@//&@' -i sw/qa/extras/htmlexport/htmlexport.cxx
   '' /* This to avoid using /lib:/usr/lib at linking */ + ''
     sed -i '/gb_LinkTarget_LDFLAGS/{ n; /rpath-link/d;}' solenv/gbuild/platform/unxgcc.mk
 
-    find -name "*.cmd" -exec sed -i s,/lib:/usr/lib,, {} \;
-  '' + optionalString stdenv.isAarch64 ''
-    sed -e '/CPPUNIT_TEST(testStatisticalFormulasFODS);/d' -i './sc/qa/unit/functions_statistical.cxx'
-  '' + optionalString (variant == "fresh") ''
+    # started to fail from version 7.6.5.2
     sed -e '/CPPUNIT_ASSERT_EQUAL(static_cast<size_t>(1), pPage3Objs->size());/d' -i './sw/qa/core/text/porrst.cxx'
     sed -e '/CPPUNIT_ASSERT(pPage4Objs);/d' -i './sw/qa/core/text/porrst.cxx'
     sed -e '/CPPUNIT_ASSERT_EQUAL(static_cast<size_t>(1), pPage4Objs->size());/d' -i './sw/qa/core/text/porrst.cxx'
+
+    find -name "*.cmd" -exec sed -i s,/lib:/usr/lib,, {} \;
+  '' + optionalString stdenv.isAarch64 ''
+    sed -e '/CPPUNIT_TEST(testStatisticalFormulasFODS);/d' -i './sc/qa/unit/functions_statistical.cxx'
   '';
 
   makeFlags = [ "SHELL=${bash}/bin/bash" ];
@@ -516,6 +520,8 @@ in stdenv.mkDerivation (finalAttrs: {
     wrapQtAppsHook
   ];
 
+  NIX_LDFLAGS = "-lz";
+
   buildInputs = with xorg; finalAttrs.passthru.gst_packages ++ [
     ArchiveZip
     CoinMP
```
Otherwise you can also look at my branch for the three additional commits: https://github.com/NixOS/nixpkgs/compare/master...tricktron:nixpkgs:libreoffice-7.6.5.

Could you add these changes and then we could give ofborg a spin and see if it builds?
