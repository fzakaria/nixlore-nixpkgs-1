From: "JuliusFreudenberger" <julius+git@jfreudenberger.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] jd-diff-patch: 2.1.2 -> 2.2.2
Date: Mon, 07 Apr 2025 10:59:26 +0000
Message-ID: <396797.patch.dd2880a5b2b0@nixpkgs.nixlore.dev>
In-Reply-To: <396797@nixpkgs.nixlore.dev>
References: <396797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396797/commits/dd2880a5b2b0e57b5665a3e38ee5aa00100aa291
X-GitHub-Login: JuliusFreudenberger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream does not ship a vendor directory anymore and moved the v2
sources into a subdirectory.
---
 pkgs/by-name/jd/jd-diff-patch/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/jd/jd-diff-patch/package.nix b/pkgs/by-name/jd/jd-diff-patch/package.nix
index cab70e23f7e6..6468239793fd 100644
--- a/pkgs/by-name/jd/jd-diff-patch/package.nix
+++ b/pkgs/by-name/jd/jd-diff-patch/package.nix
@@ -6,22 +6,24 @@
 
 buildGoModule (finalAttrs: {
   pname = "jd-diff-patch";
-  version = "2.1.2";
+  version = "2.2.2";
 
   src = fetchFromGitHub {
     owner = "josephburnett";
     repo = "jd";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-chCxbbRZEE29KVnTQWID889kJ2H4qJGVL+vsxzr6VtA=";
+    hash = "sha256-sA3NzCl9dR6cZnZNFa7Sqb1KUPSWA1h8ReZqR+SRjgk";
   };
 
+  sourceRoot = "${finalAttrs.src.name}/v2";
+
   # not including web ui
   excludedPackages = [
     "gae"
     "pack"
   ];
 
-  vendorHash = null;
+  vendorHash = "sha256-Ol+9YwtJ5P6au1aW2ss9mrU9l5G3iBviX5q1qC0K+vc=";
 
   meta = {
     description = "Commandline utility and Go library for diffing and patching JSON values";
