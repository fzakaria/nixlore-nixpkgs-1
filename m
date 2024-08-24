From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] mawk: add test version
Date: Sat, 24 Aug 2024 14:00:55 +0000
Message-ID: <337017.patch.c012e3eb24d6@nixpkgs.nixlore.dev>
In-Reply-To: <337017@nixpkgs.nixlore.dev>
References: <337017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337017/commits/c012e3eb24d6f59f6c46917f951f9f909a2997dc
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mawk/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/ma/mawk/package.nix b/pkgs/by-name/ma/mawk/package.nix
index ce9c776b5c1d..e80c75a9f66e 100644
--- a/pkgs/by-name/ma/mawk/package.nix
+++ b/pkgs/by-name/ma/mawk/package.nix
@@ -3,6 +3,7 @@
   buildPackages,
   fetchurl,
   stdenv,
+  testers,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -19,6 +20,13 @@ stdenv.mkDerivation (finalAttrs: {
 
   depsBuildBuild = [ buildPackages.stdenv.cc ];
 
+  passthru = {
+    tests.version = testers.testVersion {
+      package = finalAttrs.finalPackage;
+      command = "mawk -W version";
+    };
+  };
+
   meta = {
     homepage = "https://invisible-island.net/mawk/mawk.html";
     changelog = "https://invisible-island.net/mawk/CHANGES";
