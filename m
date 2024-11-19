From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libselinux: add upstream patch for SWIG 4.3.0
Date: Tue, 19 Nov 2024 15:00:43 +0000
Message-ID: <357297.patch.fdce27b86daa@nixpkgs.nixlore.dev>
In-Reply-To: <357297@nixpkgs.nixlore.dev>
References: <357297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357297/commits/fdce27b86daa236d096c0c8e734911809e901a77
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libselinux/package.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libselinux/package.nix b/pkgs/by-name/li/libselinux/package.nix
index e77c15e7c7ec..172b9959b704 100644
--- a/pkgs/by-name/li/libselinux/package.nix
+++ b/pkgs/by-name/li/libselinux/package.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchurl, buildPackages, pcre2, pkg-config, libsepol
+{ lib, stdenv, fetchurl, fetchpatch, buildPackages, pcre2, pkg-config, libsepol
 , enablePython ? !stdenv.hostPlatform.isStatic
 , swig ? null, python3 ? null, python3Packages
 , fts
@@ -42,6 +42,13 @@ stdenv.mkDerivation (rec {
       url = "https://git.yoctoproject.org/meta-selinux/plain/recipes-security/selinux/libselinux/0003-libselinux-restore-drop-the-obsolete-LSF-transitiona.patch?id=62b9c816a5000dc01b28e78213bde26b58cbca9d";
       sha256 = "sha256-RiEUibLVzfiRU6N/J187Cs1iPAih87gCZrlyRVI2abU=";
     })
+
+    # libselinux: fix swig bindings for 4.3.0
+    (fetchpatch {
+      url = "https://github.com/SELinuxProject/selinux/commit/8e0e718bae53fff30831b92cd784151d475a20da.patch";
+      stripLen = 1;
+      hash = "sha256-8Nd6ketQ7/r5W0sRdheqyGWHJRZ1RfGC4ehTqnHau04=";
+    })
   ];
 
   nativeBuildInputs = [ pkg-config python3 ] ++ lib.optionals enablePython [
