From: "nat" <nat@nekopon.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] spectre-meltdown-checker: add updateScript
Date: Sat, 03 May 2025 20:46:38 +0000
Message-ID: <404003.patch.ccb9ae1decb8@nixpkgs.nixlore.dev>
In-Reply-To: <404003@nixpkgs.nixlore.dev>
References: <404003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404003/commits/ccb9ae1decb8350c88b63a88544b351caeca5e5f
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spectre-meltdown-checker/package.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/sp/spectre-meltdown-checker/package.nix b/pkgs/by-name/sp/spectre-meltdown-checker/package.nix
index ed4fbb2e8693..e54ee54ffbbe 100644
--- a/pkgs/by-name/sp/spectre-meltdown-checker/package.nix
+++ b/pkgs/by-name/sp/spectre-meltdown-checker/package.nix
@@ -1,10 +1,11 @@
 {
-  lib,
-  stdenv,
+  binutils-unwrapped,
+  coreutils,
   fetchFromGitHub,
+  lib,
   makeBinaryWrapper,
-  coreutils,
-  binutils-unwrapped,
+  stdenv,
+  unstableGitUpdater,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -18,6 +19,8 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-m0f0+AFPrB2fPNd1SkSj6y9PElTdefOdI51Jgfi816w=";
   };
 
+  passthru.updateScript = unstableGitUpdater { };
+
   prePatch = ''
     substituteInPlace spectre-meltdown-checker.sh \
       --replace-fail /bin/echo ${coreutils}/bin/echo
