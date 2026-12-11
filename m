From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] charliecloud: enable strictDeps and structuredAttrs
Date: Fri, 11 Dec 2026 20:32:58 +0000
Message-ID: <601015.patch.0f6ef6546c45@nixpkgs.nixlore.dev>
In-Reply-To: <601015@nixpkgs.nixlore.dev>
References: <601015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601015/commits/0f6ef6546c4520b7fa5368d3424b233fde5ce8bb
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/charliecloud/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/ch/charliecloud/package.nix b/pkgs/by-name/ch/charliecloud/package.nix
index f14227833d94..4e84ea8a6298 100644
--- a/pkgs/by-name/ch/charliecloud/package.nix
+++ b/pkgs/by-name/ch/charliecloud/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  bashNonInteractive,
   python3,
   docker,
   autoreconfHook,
@@ -28,6 +29,8 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-Mr2Qa1PRTarJ0I8nkH/Xsq8QN3OxOfL8tpl1lL1WV0c=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
   nativeBuildInputs = [
     autoreconfHook
     makeWrapper
@@ -35,6 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
+    bashNonInteractive # Shebangs of ch-* scripts and examples
     docker
     fuse3
     (python3.withPackages (ps: [
