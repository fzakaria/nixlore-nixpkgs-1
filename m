From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] linuxPackages.zenpower: unstable-2022-11-04 -> unstable-2025-02-28
Date: Tue, 25 Mar 2025 20:36:11 +0000
Message-ID: <393199.patch.d9575d93ac2f@nixpkgs.nixlore.dev>
In-Reply-To: <393199@nixpkgs.nixlore.dev>
References: <393199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393199/commits/d9575d93ac2f48191a40a990f2491bfb6bad584f
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Switch to a fork made by a copr maintainer

https://copr.fedorainfracloud.org/coprs/shdwchn10/zenpower3/package/zenpower3-kmod/
https://gitlab.com/shdwchn10/copr-zenpower3
https://gitlab.com/shdwchn10/zenpower3

Old git.exozy.me is now https://git.unnamed.website/zenpower3/
---
 pkgs/os-specific/linux/zenpower/default.nix | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/os-specific/linux/zenpower/default.nix b/pkgs/os-specific/linux/zenpower/default.nix
index 803e1daafa96..10a61bfafa53 100644
--- a/pkgs/os-specific/linux/zenpower/default.nix
+++ b/pkgs/os-specific/linux/zenpower/default.nix
@@ -2,17 +2,18 @@
   lib,
   stdenv,
   kernel,
-  fetchgit,
+  fetchFromGitLab,
 }:
 
 stdenv.mkDerivation rec {
   pname = "zenpower";
-  version = "unstable-2022-11-04";
+  version = "unstable-2025-02-28";
 
-  src = fetchgit {
-    url = "https://git.unnamed.website/zenpower3/";
-    rev = "c176fdb0d5bcba6ba2aba99ea36812e40f47751f";
-    sha256 = "sha256-d2WH8Zv7F0phZmEKcDiaak9On+Mo9bAFhMulT/N5FWI=";
+  src = fetchFromGitLab {
+    owner = "shdwchn10";
+    repo = "zenpower3";
+    rev = "138fa0637b46a0b0a087f2ba4e9146d2f9ba2475";
+    sha256 = "sha256-kLtkG97Lje+Fd5FoYf+UlSaEyxFaETtXrSjYzFnHkjY=";
   };
 
   hardeningDisable = [ "pic" ];
