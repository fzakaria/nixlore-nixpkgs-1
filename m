From: "Atemu" <atemu.main@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/13] ffmpeg: add testVersion
Date: Tue, 23 Apr 2024 15:12:53 +0000
Message-ID: <306307.patch.8291bd17c29e@nixpkgs.nixlore.dev>
In-Reply-To: <306307@nixpkgs.nixlore.dev>
References: <306307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306307/commits/8291bd17c29e40463496b520f8601e391db161fc
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/ffmpeg/generic.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
index 55f6709c1361..a219c61d2e15 100644
--- a/pkgs/development/libraries/ffmpeg/generic.nix
+++ b/pkgs/development/libraries/ffmpeg/generic.nix
@@ -847,7 +847,13 @@ stdenv.mkDerivation (finalAttrs: {
 
   enableParallelBuilding = true;
 
-  passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+  passthru.tests = {
+    pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+    version = testers.testVersion {
+      package = finalAttrs.finalPackage;
+      parameter = "-version";
+    };
+  };
 
   meta = with lib; {
     description = "A complete, cross-platform solution to record, convert and stream audio and video";
