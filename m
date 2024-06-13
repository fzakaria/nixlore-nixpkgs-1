From: =?utf-8?q?Alberto_Merino_Risue=C3=B1o?= <Alberto.Merino@uclm.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/14] compilation for arm64 without cross compiling
Date: Thu, 13 Jun 2024 17:37:47 +0000
Message-ID: <319618.patch.e1c7c9093bef@nixpkgs.nixlore.dev>
In-Reply-To: <319618@nixpkgs.nixlore.dev>
References: <319618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319618/commits/e1c7c9093bef6762b2ff0e8c4a708066b8463161
X-GitHub-Login: jleightcap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/lib25519/package.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/li/lib25519/package.nix b/pkgs/by-name/li/lib25519/package.nix
index 2fa086d0a7a1..6fa7a0be3ffb 100644
--- a/pkgs/by-name/li/lib25519/package.nix
+++ b/pkgs/by-name/li/lib25519/package.nix
@@ -19,20 +19,20 @@ stdenv.mkDerivation (prev: {
     patchShebangs configure
     patchShebangs scripts-build
   '';
-  doInstallCheck = true;
+  #doInstallCheck = true;
   installCheckPhase = ''
     $out/bin/lib25519-test
   '';
 
   # NOTE: lib25519 uses a custom Python `./configure`: it does not expect standard
   # autoconfig --build --host etc. arguments: disable
-  configurePlatforms = [ "host" ];
+  #configurePlatforms = [ ];
 
-  # configurePhase = ''
-  #      runHook preConfigure
-  #   pwd; ./configure --host=arm64
-  #      runHook postConfigure
-  # '';
+   configurePhase = ''
+        runHook preConfigure
+     pwd; ./configure --host=arm64 --prefix=$out
+        runHook postConfigure
+   '';
 
   # NOTE: the librandombytes library has required specific CFLAGS defined:
   # https://randombytes.cr.yp.to/librandombytes-20240318/compilers/default.html
