From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] libllvm: use updateAutotoolsGnuConfigScriptsHook to fix FreeBSD->other cross build
Date: Sun, 17 Nov 2024 17:00:10 +0000
Message-ID: <356763.patch.05dc4b5ac8bb@nixpkgs.nixlore.dev>
In-Reply-To: <356763@nixpkgs.nixlore.dev>
References: <356763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356763/commits/05dc4b5ac8bb35cb2451075a0ba03df992fed6fe
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/llvm/common/llvm/default.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/llvm/common/llvm/default.nix b/pkgs/development/compilers/llvm/common/llvm/default.nix
index ce35c039fc8c..c696b001aa31 100644
--- a/pkgs/development/compilers/llvm/common/llvm/default.nix
+++ b/pkgs/development/compilers/llvm/common/llvm/default.nix
@@ -24,6 +24,7 @@
 , which
 , sysctl
 , buildLlvmTools
+, updateAutotoolsGnuConfigScriptsHook
 , debugVersion ? false
 , doCheck ? !stdenv.hostPlatform.isAarch32 && (if lib.versionOlder release_version "15" then stdenv.hostPlatform.isLinux else true)
   && (!stdenv.hostPlatform.isx86_32 /* TODO: why */) && (!stdenv.hostPlatform.isMusl)
@@ -112,7 +113,12 @@ stdenv.mkDerivation (finalAttrs: {
     "shadowstack"
   ];
 
-  nativeBuildInputs = [ cmake ]
+  nativeBuildInputs = [
+    cmake
+    # while this is not an autotools build, it still includes a config.guess
+    # this is needed until scripts are updated to not use /usr/bin/uname on FreeBSD native
+    updateAutotoolsGnuConfigScriptsHook
+  ]
     ++ (lib.optional (lib.versionAtLeast release_version "15") ninja)
     ++ [ python ]
     ++ optionals enableManpages [
