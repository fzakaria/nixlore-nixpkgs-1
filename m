From: "Michael Bishop" <cleverca22@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/20] fix a small eval error
Date: Tue, 07 May 2024 17:20:19 +0000
Message-ID: <309896.patch.250aabd0bec6@nixpkgs.nixlore.dev>
In-Reply-To: <309896@nixpkgs.nixlore.dev>
References: <309896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309896/commits/250aabd0bec61c0e6e744001c36e597e691b9b4e
X-GitHub-Login: cleverca22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/bintools-wrapper/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/bintools-wrapper/default.nix b/pkgs/build-support/bintools-wrapper/default.nix
index 22f4f2117689..49c3b8fd12ec 100644
--- a/pkgs/build-support/bintools-wrapper/default.nix
+++ b/pkgs/build-support/bintools-wrapper/default.nix
@@ -56,7 +56,7 @@
     #    - static armv7l, where compilation fails.
     && !(targetPlatform.isAarch && targetPlatform.isStatic)
   ) "pie"
-  ++ lib.optional (targetPlatform.libc != "uclibc") "stackprotector"
+  ++ lib.optional (stdenvNoCC.targetPlatform.libc != "uclibc") "stackprotector"
 
 # Darwin code signing support utilities
 , postLinkSignHook ? null, signingUtils ? null
