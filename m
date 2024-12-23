From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] budgie-screensaver: Fix GCC 14 build
Date: Mon, 23 Dec 2024 17:26:37 +0000
Message-ID: <367708.patch.c81571ad8aaf@nixpkgs.nixlore.dev>
In-Reply-To: <367708@nixpkgs.nixlore.dev>
References: <367708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367708/commits/c81571ad8aaf504da19bc2dcf14cb9870ba2c9ca
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://hydra.nixos.org/build/282164464/nixlog/3
---
 pkgs/by-name/bu/budgie-screensaver/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/bu/budgie-screensaver/package.nix b/pkgs/by-name/bu/budgie-screensaver/package.nix
index 339b800800f4..4a87fdaeca49 100644
--- a/pkgs/by-name/bu/budgie-screensaver/package.nix
+++ b/pkgs/by-name/bu/budgie-screensaver/package.nix
@@ -56,7 +56,9 @@ stdenv.mkDerivation (finalAttrs: {
     xorg.libXxf86vm
   ];
 
-  env.NIX_CFLAGS_COMPILE = "-D_POSIX_C_SOURCE";
+  # Fix GCC 14 build.
+  # https://hydra.nixos.org/build/282164464/nixlog/3
+  env.NIX_CFLAGS_COMPILE = "-D_POSIX_C_SOURCE -Wno-implicit-function-declaration";
 
   passthru = {
     tests.version = testers.testVersion {
