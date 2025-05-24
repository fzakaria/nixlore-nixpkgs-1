From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/14] cubeb: add pcsx2 and duckstation to tests
Date: Sat, 24 May 2025 21:52:40 +0000
Message-ID: <410640.patch.0abfee465418@nixpkgs.nixlore.dev>
In-Reply-To: <410640@nixpkgs.nixlore.dev>
References: <410640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410640/commits/0abfee4654187a82f2dba07b6cdf28b796988900
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 pkgs/by-name/cu/cubeb/package.nix | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/cu/cubeb/package.nix b/pkgs/by-name/cu/cubeb/package.nix
index 2592fc06bc7c..79c84d8ffa57 100644
--- a/pkgs/by-name/cu/cubeb/package.nix
+++ b/pkgs/by-name/cu/cubeb/package.nix
@@ -11,7 +11,12 @@
   sndio,
   speexdsp,
   validatePkgConfig,
+
+  # passthru.tests
   testers,
+  pcsx2,
+  duckstation,
+
   alsaSupport ? !stdenv.hostPlatform.isDarwin,
   pulseSupport ? !stdenv.hostPlatform.isDarwin,
   jackSupport ? !stdenv.hostPlatform.isDarwin,
@@ -71,7 +76,12 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru = {
     updateScript = unstableGitUpdater { hardcodeZeroVersion = true; };
-    tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+
+    tests = {
+      # These packages depend on a patched version of cubeb
+      inherit pcsx2 duckstation;
+      pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+    };
   };
 
   meta = {
