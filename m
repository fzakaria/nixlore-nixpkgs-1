From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] apbs: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 08:39:39 +0000
Message-ID: <601194.patch.dd175bd70f85@nixpkgs.nixlore.dev>
In-Reply-To: <601194@nixpkgs.nixlore.dev>
References: <601194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601194/commits/dd175bd70f8501927a84287ef4e0f5dafe4ad339
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/apbs/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ap/apbs/package.nix b/pkgs/by-name/ap/apbs/package.nix
index 1b367e4fd744..848ce1d5f582 100644
--- a/pkgs/by-name/ap/apbs/package.nix
+++ b/pkgs/by-name/ap/apbs/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   stdenv,
+  bashNonInteractive,
   fetchFromGitHub,
   cmake,
   blas,
@@ -77,15 +78,19 @@ stdenv.mkDerivation (finalAttrs: {
       --replace '"rU"' '"r"'
   '';
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     cmake
+    python3 # Test runner
   ];
 
   buildInputs = [
+    bashNonInteractive # Shebangs of example scripts
     fetk
     suitesparse
     blas
-    python3
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     libintl
