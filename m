From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] open-watcom-v2-unwrapped: 0-unstable-2024-10-13 -> 0-unstable-2025-05-07
Date: Thu, 08 May 2025 13:11:34 +0000
Message-ID: <405240.patch.e94a9bb87b03@nixpkgs.nixlore.dev>
In-Reply-To: <405240@nixpkgs.nixlore.dev>
References: <405240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405240/commits/e94a9bb87b0335d0675b9fd6e721876451f6215b
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/open-watcom/v2.nix | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/compilers/open-watcom/v2.nix b/pkgs/development/compilers/open-watcom/v2.nix
index f518605539f0..2d4761b382f2 100644
--- a/pkgs/development/compilers/open-watcom/v2.nix
+++ b/pkgs/development/compilers/open-watcom/v2.nix
@@ -14,13 +14,13 @@
 stdenv.mkDerivation rec {
   pname = "${passthru.prettyName}-unwrapped";
   # nixpkgs-update: no auto update
-  version = "0-unstable-2024-10-13";
+  version = "0-unstable-2025-05-07";
 
   src = fetchFromGitHub {
     owner = "open-watcom";
     repo = "open-watcom-v2";
-    rev = "f0a6465832643ba08b7f94fb814c552804fb395b";
-    hash = "sha256-rT3z0KrkCZ78SbsK2CEHfvJa1TEnRH2kwhzZhi8fZDo=";
+    rev = "b168de07a7c32ad82b77dd56671b6a51a11dab70";
+    hash = "sha256-9NNJcDHxOo+NKZraGqsHqK5whO3nL0QTeh+imzhThTg=";
   };
 
   postPatch =
@@ -29,19 +29,19 @@ stdenv.mkDerivation rec {
 
       for dateSource in bld/wipfc/configure; do
         substituteInPlace $dateSource \
-          --replace '`date ' '`date -ud "@$SOURCE_DATE_EPOCH" '
+          --replace-fail '`date ' '`date -ud "@$SOURCE_DATE_EPOCH" '
       done
 
       substituteInPlace bld/watcom/h/banner.h \
-        --replace '__DATE__' "\"$(date -ud "@$SOURCE_DATE_EPOCH" +'%b %d %Y')\"" \
-        --replace '__TIME__' "\"$(date -ud "@$SOURCE_DATE_EPOCH" +'%T')\""
+        --replace-fail '__DATE__' "\"$(date -ud "@$SOURCE_DATE_EPOCH" +'%b %d %Y')\"" \
+        --replace-fail '__TIME__' "\"$(date -ud "@$SOURCE_DATE_EPOCH" +'%T')\""
 
       substituteInPlace build/makeinit \
-        --replace '$+$(%__CYEAR__)$-' "$(date -ud "@$SOURCE_DATE_EPOCH" +'%Y')"
+        --replace-fail '$+$(%__CYEAR__)$-' "$(date -ud "@$SOURCE_DATE_EPOCH" +'%Y')"
     ''
     + lib.optionalString (!stdenv.hostPlatform.isDarwin) ''
       substituteInPlace build/mif/local.mif \
-        --replace '-static' ""
+        --replace-fail '-static' ""
     '';
 
   nativeBuildInputs =
