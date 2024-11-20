From: "FliegendeWurst" <2012gdwu+github@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libselinux: fix build with new swig
Date: Wed, 20 Nov 2024 19:04:31 +0000
Message-ID: <357628.patch.28c4f4db8cdc@nixpkgs.nixlore.dev>
In-Reply-To: <357628@nixpkgs.nixlore.dev>
References: <357628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357628/commits/28c4f4db8cdca469483802110136c963ef141415
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libselinux/package.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libselinux/package.nix b/pkgs/by-name/li/libselinux/package.nix
index e77c15e7c7ec..af573240a36a 100644
--- a/pkgs/by-name/li/libselinux/package.nix
+++ b/pkgs/by-name/li/libselinux/package.nix
@@ -1,7 +1,7 @@
 { lib, stdenv, fetchurl, buildPackages, pcre2, pkg-config, libsepol
 , enablePython ? !stdenv.hostPlatform.isStatic
 , swig ? null, python3 ? null, python3Packages
-, fts
+, fts, fetchpatch2
 }:
 
 assert enablePython -> swig != null && python3 != null;
@@ -42,6 +42,13 @@ stdenv.mkDerivation (rec {
       url = "https://git.yoctoproject.org/meta-selinux/plain/recipes-security/selinux/libselinux/0003-libselinux-restore-drop-the-obsolete-LSF-transitiona.patch?id=62b9c816a5000dc01b28e78213bde26b58cbca9d";
       sha256 = "sha256-RiEUibLVzfiRU6N/J187Cs1iPAih87gCZrlyRVI2abU=";
     })
+    # patch for swig 4.3.0
+    # remove on next update
+    (fetchpatch2 {
+      url = "https://github.com/SELinuxProject/selinux/commit/8e0e718bae53fff30831b92cd784151d475a20da.patch";
+      sha256 = "sha256-4PViLm84HkOzBEflYzc2snc5t84lVNs+ejcSJQwCpDg=";
+      stripLen = 1;
+    })
   ];
 
   nativeBuildInputs = [ pkg-config python3 ] ++ lib.optionals enablePython [
