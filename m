From: "Kamilla Ova" <me@kamillaova.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libvisual: fix cross-compilation
Date: Sat, 27 Apr 2024 17:42:50 +0000
Message-ID: <307273.patch.25a4bb011f7b@nixpkgs.nixlore.dev>
In-Reply-To: <307273@nixpkgs.nixlore.dev>
References: <307273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307273/commits/25a4bb011f7bc8e97db0757f0cec7c530ce29034
X-GitHub-Login: Kamillaova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libvisual/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/libraries/libvisual/default.nix b/pkgs/development/libraries/libvisual/default.nix
index 52ea32f75832..2a84b4da0ea1 100644
--- a/pkgs/development/libraries/libvisual/default.nix
+++ b/pkgs/development/libraries/libvisual/default.nix
@@ -47,6 +47,9 @@ stdenv.mkDerivation rec {
   configureFlags = lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) [
     # Remove once "sdl-cross-prereq.patch" patch above is removed.
     "--disable-lv-tool"
+  ] ++ lib.optionals (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
+    "ac_cv_func_malloc_0_nonnull=yes"
+    "ac_cv_func_realloc_0_nonnull=yes"
   ];
 
   meta = {
