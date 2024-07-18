From: "Michael Bishop" <cleverca22@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3*: apply backport fix to ppc64 as well
Date: Thu, 18 Jul 2024 04:39:28 +0000
Message-ID: <328091.patch.48acb2ac49c9@nixpkgs.nixlore.dev>
In-Reply-To: <328091@nixpkgs.nixlore.dev>
References: <328091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328091/commits/48acb2ac49c9b9bdca050625be528f2efc4f123c
X-GitHub-Login: cleverca22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/python/cpython/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/python/cpython/default.nix b/pkgs/development/interpreters/python/cpython/default.nix
index 5a1172786147..b594dd47362d 100644
--- a/pkgs/development/interpreters/python/cpython/default.nix
+++ b/pkgs/development/interpreters/python/cpython/default.nix
@@ -368,7 +368,7 @@ in with passthru; stdenv.mkDerivation (finalAttrs: {
   in [
     "${mingw-patch}/*.patch"
   ]) ++ optionals (pythonAtLeast "3.12" && (stdenv.hostPlatform != stdenv.buildPlatform) && (
-    stdenv.hostPlatform.isAarch32 || stdenv.hostPlatform.isAarch64 || stdenv.hostPlatform.isRiscV
+    stdenv.hostPlatform.isAarch32 || stdenv.hostPlatform.isAarch64 || stdenv.hostPlatform.isRiscV || stdenv.hostPlatform.isPower64
   )) [
     # backport fix for various platforms; armv7l, riscv64
     # https://github.com/python/cpython/pull/121178
