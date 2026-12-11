From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] innoextract: 1.9-unstable-2025-02-06 -> 1.13.0
Date: Fri, 11 Dec 2026 17:03:02 +0000
Message-ID: <600909.patch.b93b7b0a4f89@nixpkgs.nixlore.dev>
In-Reply-To: <600909@nixpkgs.nixlore.dev>
References: <600909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600909/commits/b93b7b0a4f897c9f2ba3cf9513223d6768fc5b50
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/crazy-max/innoextract/blob/v1.13.0/CHANGELOG
---
 pkgs/by-name/in/innoextract/package.nix | 34 ++++++++++++-------------
 1 file changed, 16 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/in/innoextract/package.nix b/pkgs/by-name/in/innoextract/package.nix
index 133d5bf881e4..d67abde24a18 100644
--- a/pkgs/by-name/in/innoextract/package.nix
+++ b/pkgs/by-name/in/innoextract/package.nix
@@ -4,36 +4,32 @@
   fetchFromGitHub,
   boost,
   cmake,
-  fetchpatch2,
+  nix-update-script,
   unar,
-  unstableGitUpdater,
+  versionCheckHook,
   xz,
   withGog ? false,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "innoextract";
-  version = "1.9-unstable-2025-02-06";
+  version = "1.13.0";
 
   __structuredAttrs = true;
   strictDeps = true;
 
   src = fetchFromGitHub {
-    owner = "dscharrer";
+    owner = "crazy-max";
     repo = "innoextract";
-    rev = "6e9e34ed0876014fdb46e684103ef8c3605e382e";
-    hash = "sha256-bgACPDo1phjIiwi336JEB1UAJKyL2NmCVOhyZxBFLJo=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-5o+91k4ltjN7aFhdn/JL/bwEg20PZZsgTJqqRK91oWE=";
   };
 
-  patches = [
-    (fetchpatch2 {
-      url = "https://github.com/dscharrer/innoextract/commit/882796e0e9b134b02deeaae4bbfe92920adb6fe2.patch?full_index=1";
-      hash = "sha256-lNFRWdslmPaOKAI12bJllb0V2USwsmi3qkpOTENI88g=";
-      name = "innoextract-boost-1.89.patch";
-    })
-  ];
-
-  postPatch = lib.optionalString withGog ''
+  postPatch = ''
+    substituteInPlace VERSION \
+      --replace-fail "innoextract dev" "innoextract ${finalAttrs.version}"
+  ''
+  + lib.optionalString withGog ''
     substituteInPlace src/cli/gog.cpp \
       --replace-fail 'args.push_back("unar");' 'args.push_back("${lib.getExe' unar "unar"}");' \
       --replace-fail 'args.push_back("lsar");' 'args.push_back("${lib.getExe' unar "lsar"}");'
@@ -56,13 +52,15 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   doCheck = true;
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
 
-  passthru.updateScript = unstableGitUpdater { };
+  passthru.updateScript = nix-update-script { };
 
   meta = {
     description = "Tool to unpack installers created by Inno Setup";
-    homepage = "https://constexpr.org/innoextract/";
-    changelog = "https://github.com/dscharrer/innoextract/blob/${finalAttrs.src.rev}/CHANGELOG";
+    homepage = "https://github.com/crazy-max/innoextract";
+    changelog = "https://github.com/crazy-max/innoextract/blob/${finalAttrs.src.tag}/CHANGELOG";
     license = lib.licenses.zlib;
     maintainers = [ ];
     platforms = lib.platforms.unix;
