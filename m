From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] innoextract: 1.9-unstable-2025-02-06 -> 1.13.0
Date: Fri, 11 Dec 2026 17:03:02 +0000
Message-ID: <600909.patch.68f1a39e15f1@nixpkgs.nixlore.dev>
In-Reply-To: <600909@nixpkgs.nixlore.dev>
References: <600909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600909/commits/68f1a39e15f121f1b9499b2f8a7ae416d2aff41d
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/crazy-max/innoextract/blob/v1.13.0/CHANGELOG
---
 pkgs/by-name/in/innoextract/package.nix | 31 ++++++++++++-------------
 1 file changed, 15 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/in/innoextract/package.nix b/pkgs/by-name/in/innoextract/package.nix
index 44f292a182a9..b1e2e188f29d 100644
--- a/pkgs/by-name/in/innoextract/package.nix
+++ b/pkgs/by-name/in/innoextract/package.nix
@@ -4,36 +4,33 @@
   fetchFromGitHub,
   boost,
   cmake,
-  fetchpatch2,
   makeBinaryWrapper,
   mold,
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
+  postPatch = ''
+    substituteInPlace VERSION \
+      --replace-fail "innoextract dev" "innoextract ${finalAttrs.version}"
+  '';
 
   nativeBuildInputs = [
     cmake
@@ -55,18 +52,20 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   doCheck = true;
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
 
   postFixup = lib.optionalString withGog ''
     wrapProgram $out/bin/innoextract \
       --prefix PATH : ${lib.makeBinPath [ unar ]}
   '';
 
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
