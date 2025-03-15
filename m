From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] makeBinaryWrapper: generate static executables when isStatic
Date: Sat, 15 Mar 2025 05:41:37 +0000
Message-ID: <390021.patch.32d461c57db3@nixpkgs.nixlore.dev>
In-Reply-To: <390021@nixpkgs.nixlore.dev>
References: <390021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390021/commits/32d461c57db38473acdaedebf0c6f1c04bdd486e
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/makeBinaryWrapper/make-binary-wrapper.sh | 1 +
 pkgs/by-name/ma/makeBinaryWrapper/package.nix            | 2 ++
 2 files changed, 3 insertions(+)

diff --git a/pkgs/by-name/ma/makeBinaryWrapper/make-binary-wrapper.sh b/pkgs/by-name/ma/makeBinaryWrapper/make-binary-wrapper.sh
index 3948342a36fc..eb74ba422eb2 100644
--- a/pkgs/by-name/ma/makeBinaryWrapper/make-binary-wrapper.sh
+++ b/pkgs/by-name/ma/makeBinaryWrapper/make-binary-wrapper.sh
@@ -52,6 +52,7 @@ makeBinaryWrapper() {
         -Wno-overlength-strings \
         -Os \
         -x c \
+        @static@ \
         -o "$wrapper" -
 }
 
diff --git a/pkgs/by-name/ma/makeBinaryWrapper/package.nix b/pkgs/by-name/ma/makeBinaryWrapper/package.nix
index 3ee645ad91f8..d6d41188f8b8 100644
--- a/pkgs/by-name/ma/makeBinaryWrapper/package.nix
+++ b/pkgs/by-name/ma/makeBinaryWrapper/package.nix
@@ -1,4 +1,5 @@
 {
+  stdenv,
   targetPackages,
   lib,
   makeSetupHook,
@@ -20,6 +21,7 @@ makeSetupHook {
         cc.isClang && !cc.stdenv.hostPlatform.isDarwin
       ) "--ld-path=${cc.targetPrefix}ld"
     }";
+    static = lib.optionalString stdenv.targetPlatform.isStatic "-static";
   };
 
   passthru = {
