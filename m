From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python311Packages.libselinux: fix build
Date: Tue, 26 Nov 2024 11:39:08 +0000
Message-ID: <359246.patch.949d56977319@nixpkgs.nixlore.dev>
In-Reply-To: <359246@nixpkgs.nixlore.dev>
References: <359246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359246/commits/949d56977319ba165e6b008545a0d03c02a60773
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libselinux/package.nix | 8 ++++----
 pkgs/top-level/python-packages.nix     | 1 +
 2 files changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/li/libselinux/package.nix b/pkgs/by-name/li/libselinux/package.nix
index 3f0034591145..4d5cbbb11e32 100644
--- a/pkgs/by-name/li/libselinux/package.nix
+++ b/pkgs/by-name/li/libselinux/package.nix
@@ -7,10 +7,10 @@
   pcre2,
   pkg-config,
   libsepol,
-  enablePython ? !stdenv.hostPlatform.isStatic,
+  enablePython ? false,
   swig ? null,
   python3 ? null,
-  python3Packages,
+  python3Packages ? null,
   fts,
 }:
 
@@ -46,7 +46,7 @@ stdenv.mkDerivation (
       # normalizing the patch.
       (fetchurl {
         url = "https://lore.kernel.org/selinux/20211113141616.361640-1-hi@alyssa.is/raw";
-        sha256 = "16a2s2ji9049892i15yyqgp4r20hi1hij4c1s4s8law9jsx65b3n";
+        hash = "sha256-dqxiupaJK4o00YERGWGIEIhM7sPelxBFQomAFKXQQpk=";
         postFetch = ''
           mv "$out" $TMPDIR/patch
           ${buildPackages.patchutils_0_3_3}/bin/filterdiff \
@@ -56,7 +56,7 @@ stdenv.mkDerivation (
 
       (fetchurl {
         url = "https://git.yoctoproject.org/meta-selinux/plain/recipes-security/selinux/libselinux/0003-libselinux-restore-drop-the-obsolete-LSF-transitiona.patch?id=62b9c816a5000dc01b28e78213bde26b58cbca9d";
-        sha256 = "sha256-RiEUibLVzfiRU6N/J187Cs1iPAih87gCZrlyRVI2abU=";
+        hash = "sha256-RiEUibLVzfiRU6N/J187Cs1iPAih87gCZrlyRVI2abU=";
       })
 
       # libselinux: fix swig bindings for 4.3.0
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ad888129ddb2..4f51c6f267f5 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7333,6 +7333,7 @@ self: super: with self; {
       p.override {
         enablePython = true;
         python3 = python;
+        python3Packages = pythonPackages;
       })
     (p: p.py)
   ];
