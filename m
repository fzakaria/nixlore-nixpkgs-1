From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] node-gyp: fix cross builds
Date: Thu, 06 Mar 2025 21:12:06 +0000
Message-ID: <387729.patch.d93bc55f857e@nixpkgs.nixlore.dev>
In-Reply-To: <387729@nixpkgs.nixlore.dev>
References: <387729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387729/commits/d93bc55f857e225350feb94b3c63bea43e1a7b39
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gyp was never designed for cross compiling. However, it works perfectly
fine if you just replace all uses of `sys.platform` with a constant.
---
 pkgs/by-name/no/node-gyp/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/no/node-gyp/package.nix b/pkgs/by-name/no/node-gyp/package.nix
index bfcfb8876757..d440e1a228b3 100644
--- a/pkgs/by-name/no/node-gyp/package.nix
+++ b/pkgs/by-name/no/node-gyp/package.nix
@@ -1,4 +1,5 @@
 {
+  stdenv,
   buildNpmPackage,
   fetchFromGitHub,
   lib,
@@ -20,6 +21,7 @@
 
   postPatch = ''
     ln -s ${./package-lock.json} package-lock.json
+    sed -E -i -e 's/sys.platform/"${stdenv.targetPlatform.parsed.kernel.name}"/g' gyp/pylib/gyp/**.py
   '';
 
   dontNpmBuild = true;
