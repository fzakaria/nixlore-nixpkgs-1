From: "MilesCranmer" <miles.cranmer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/39] only patchelf on linux
Date: Fri, 07 Jun 2024 04:06:53 +0000
Message-ID: <317900.patch.9de74f1ea602@nixpkgs.nixlore.dev>
In-Reply-To: <317900@nixpkgs.nixlore.dev>
References: <317900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317900/commits/9de74f1ea60251d50bb7fd363fd47cdcba730365
X-GitHub-Login: MilesCranmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/julia/generic.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/julia/generic.nix b/pkgs/development/compilers/julia/generic.nix
index 50b99bc64ec3..0bbafcb696d1 100644
--- a/pkgs/development/compilers/julia/generic.nix
+++ b/pkgs/development/compilers/julia/generic.nix
@@ -77,10 +77,12 @@ stdenv.mkDerivation rec {
 
   # remove forbidden reference to $TMPDIR
   preFixup = ''
+  ''
+  + lib.optionalString stdenv.isLinux (''
     for file in libcurl.so libgmpxx.so libmpfr.so; do
       patchelf --shrink-rpath --allowed-rpath-prefixes ${builtins.storeDir} "$out/lib/julia/$file"
     done
-  '';
+  '');
 
   # tests are flaky for aarch64-linux on hydra
   doInstallCheck = if (lib.versionOlder version "1.10") then !stdenv.hostPlatform.isAarch64 else true;
