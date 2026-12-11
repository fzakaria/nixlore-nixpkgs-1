From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] innoextract: modernize
Date: Fri, 11 Dec 2026 17:03:01 +0000
Message-ID: <600909.patch.6c39d63fd689@nixpkgs.nixlore.dev>
In-Reply-To: <600909@nixpkgs.nixlore.dev>
References: <600909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600909/commits/6c39d63fd6891e17760073ffb43beb4a04fb542f
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/innoextract/package.nix | 57 ++++++++++++++-----------
 1 file changed, 33 insertions(+), 24 deletions(-)

diff --git a/pkgs/by-name/in/innoextract/package.nix b/pkgs/by-name/in/innoextract/package.nix
index e0dee4e21768..a0056a05bbbc 100644
--- a/pkgs/by-name/in/innoextract/package.nix
+++ b/pkgs/by-name/in/innoextract/package.nix
@@ -2,21 +2,23 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  boost,
   cmake,
-  makeWrapper,
-  boost188,
+  fetchpatch2,
+  makeBinaryWrapper,
+  unar,
+  unstableGitUpdater,
   xz,
-  libiconv,
-  mold,
   withGog ? false,
-  unar ? null,
-  unstableGitUpdater,
 }:
 
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "innoextract";
   version = "1.9-unstable-2025-02-06";
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   src = fetchFromGitHub {
     owner = "dscharrer";
     repo = "innoextract";
@@ -24,42 +26,49 @@ stdenv.mkDerivation {
     hash = "sha256-bgACPDo1phjIiwi336JEB1UAJKyL2NmCVOhyZxBFLJo=";
   };
 
-  buildInputs = [
-    xz
-    # pin to oplder boost188 as boost189
-    # fails to find cmake bits: https://github.com/dscharrer/innoextract/pull/199
-    boost188
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [ libiconv ];
-
-  # Python is reported as missing during the build, however
-  # including Python does not change the output.
+  patches = [
+    (fetchpatch2 {
+      url = "https://github.com/dscharrer/innoextract/commit/882796e0e9b134b02deeaae4bbfe92920adb6fe2.patch?full_index=1";
+      hash = "sha256-lNFRWdslmPaOKAI12bJllb0V2USwsmi3qkpOTENI88g=";
+      name = "innoextract-boost-1.89.patch";
+    })
+  ];
 
   nativeBuildInputs = [
     cmake
-    makeWrapper
-    mold
+  ]
+  ++ lib.optionals withGog [ makeBinaryWrapper ];
+
+  buildInputs = [
+    boost
+    xz
   ];
 
-  cmakeFlags = [ (lib.cmakeFeature "USE_LD" "mold") ];
+  cmakeFlags = [
+    (lib.cmakeBool "BUILD_DECRYPTION" true)
+    (lib.cmakeBool "BUILD_TESTS" finalAttrs.finalPackage.doCheck)
+    (lib.cmakeBool "USE_LZMA" true)
+    (lib.cmakeBool "STRICT_USE" true)
+    (lib.cmakeFeature "USE_LD" "default")
+    (lib.cmakeFeature "WITH_CONV" "iconv")
+  ];
 
-  strictDeps = true;
+  doCheck = true;
 
-  # we need unar to for multi-archive extraction
   postFixup = lib.optionalString withGog ''
     wrapProgram $out/bin/innoextract \
       --prefix PATH : ${lib.makeBinPath [ unar ]}
   '';
 
-  # use unstable as latest release does not yet support cmake-4
   passthru.updateScript = unstableGitUpdater { };
 
   meta = {
     description = "Tool to unpack installers created by Inno Setup";
     homepage = "https://constexpr.org/innoextract/";
+    changelog = "https://github.com/dscharrer/innoextract/blob/${finalAttrs.src.rev}/CHANGELOG";
     license = lib.licenses.zlib;
     maintainers = [ ];
     platforms = lib.platforms.unix;
     mainProgram = "innoextract";
   };
-}
+})
