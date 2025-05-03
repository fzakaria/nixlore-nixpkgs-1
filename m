From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xtreemfs: unbreak by pinning boost
Date: Sat, 03 May 2025 19:57:44 +0000
Message-ID: <403995.patch.4f675b5144e8@nixpkgs.nixlore.dev>
In-Reply-To: <403995@nixpkgs.nixlore.dev>
References: <403995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403995/commits/4f675b5144e84cdfd4b41d05d88d646ed353daa4
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xt/xtreemfs/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/xt/xtreemfs/package.nix b/pkgs/by-name/xt/xtreemfs/package.nix
index eed43270e18d..7b4cf66786ee 100644
--- a/pkgs/by-name/xt/xtreemfs/package.nix
+++ b/pkgs/by-name/xt/xtreemfs/package.nix
@@ -7,7 +7,7 @@
   stripJavaArchivesHook,
   ant,
   attr,
-  boost,
+  boost186,
   cmake,
   file,
   fuse,
@@ -18,6 +18,10 @@
   which,
 }:
 
+let
+  boost = boost186;
+in
+
 stdenv.mkDerivation {
   pname = "XtreemFS";
   # using unstable release because stable (v1.5.1) has broken repl java plugin
