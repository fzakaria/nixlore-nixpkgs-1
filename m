From: "Jeremy Kolb" <kjeremy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/13] Update list-of-shame
Date: Tue, 23 Jan 2024 19:49:03 +0000
Message-ID: <283295.patch.3559fb24b78b@nixpkgs.nixlore.dev>
In-Reply-To: <283295@nixpkgs.nixlore.dev>
References: <283295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283295/commits/3559fb24b78bdd9e9da951a58a95d48b7604b70a
X-GitHub-Login: kjeremy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/generic/make-derivation.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
index c2e5711e272d..ab2c6a292393 100644
--- a/pkgs/stdenv/generic/make-derivation.nix
+++ b/pkgs/stdenv/generic/make-derivation.nix
@@ -21,6 +21,7 @@ let
           "python-remove-bin-bytecode-hook"
           "python-remove-tests-dir-hook"
           "python-remove-tests-dir-hook"
+          "python-runtime-deps-check-hook.sh"
           "python3-3.11.5-env"
           "setuptools-check-hook"
           "setuptools-setup-hook"
@@ -37,9 +38,8 @@ let
           "libunwind"
 
           # shame on you, embedded ARM!
-          "arm-none-eabi-stage-final-gcc-wrapper"
-          "arm-none-eabi-binutils-wrapper"
           "arm-none-eabi-gcc-wrapper"
+          "arm-none-eabi-binutils-wrapper"
 
           # wasm doesn't care about shamefulness, so I won't bother...
           "rustc-wasm32"
@@ -49,16 +49,16 @@ let
           # improvement: convert makeScope to makeScopeWithSplicing'
           # may not fix it but it'll improve the set
           # https://github.com/NixOS/nixpkgs/blob/53aa767c849b159cdb8c59dce4a5a44f167fc31b/pkgs/os-specific/windows/default.nix#L20
-          "mcfgthreads"
-          "i686-w64-mingw32-stage-final-gcc-wrapper"
-          "x86_64-w64-mingw32-stage-final-gcc-wrapper"
+          "mcfgthread"
+          "i686-w64-mingw32-gcc-wrapper"
+          "x86_64-w64-mingw32-gcc-wrapper"
 
           # other shameful derivations
           "git-minimal"
           "busybox"
-          "avr-stage-final-gcc-wrapper"
+          "avr-gcc-wrapper"
           "boost-build"
-          "cmake-boot"
+          "cmake-minimal"
           "perl" # only for libxcrypt; we should fix this
         ]);
 in
