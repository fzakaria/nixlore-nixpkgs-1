From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] chromaprint: add nix-update-script
Date: Thu, 27 Feb 2025 22:05:16 +0000
Message-ID: <385652.patch.38a133a96601@nixpkgs.nixlore.dev>
In-Reply-To: <385652@nixpkgs.nixlore.dev>
References: <385652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385652/commits/38a133a966018812de2b9672c420888ef8de4d32
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chromaprint/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ch/chromaprint/package.nix b/pkgs/by-name/ch/chromaprint/package.nix
index 742243276234..457f6985a7e0 100644
--- a/pkgs/by-name/ch/chromaprint/package.nix
+++ b/pkgs/by-name/ch/chromaprint/package.nix
@@ -11,6 +11,7 @@
   zlib,
   testers,
   validatePkgConfig,
+  nix-update-script,
   withExamples ? true,
   withTools ? true,
 }:
@@ -70,7 +71,10 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "BUILD_TOOLS" withTools)
   ];
 
-  passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+  passthru = {
+    updateScript = nix-update-script { };
+    tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+  };
 
   meta =
     {
