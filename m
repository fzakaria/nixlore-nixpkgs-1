From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Revert "inetutils: fix build on x86_64-darwin"
Date: Sat, 04 Jan 2025 22:54:07 +0000
Message-ID: <370999.patch.31b249af51eb@nixpkgs.nixlore.dev>
In-Reply-To: <370999@nixpkgs.nixlore.dev>
References: <370999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370999/commits/31b249af51eb2a4f37e7e993e177334001c9d78e
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should no longer be necessary, per the comment.

This reverts commit 2feff8a9bf1e688ea70c1df724c9b4235b891ee0.
---
 pkgs/by-name/in/inetutils/package.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/pkgs/by-name/in/inetutils/package.nix b/pkgs/by-name/in/inetutils/package.nix
index 53c8a2de9bc4..ddd96ffb3042 100644
--- a/pkgs/by-name/in/inetutils/package.nix
+++ b/pkgs/by-name/in/inetutils/package.nix
@@ -39,12 +39,6 @@ stdenv.mkDerivation rec {
     libxcrypt
   ];
 
-  env = lib.optionalAttrs stdenv.hostPlatform.isDarwin {
-    # This is a temporary workaround for missing headers in the 10.12 SDK to avoid a mass rebuild.
-    # A commit to revert this change will be included in the fix PR targeting staging.
-    NIX_CFLAGS_COMPILE = "-Wno-error=implicit-function-declaration";
-  };
-
   # Don't use help2man if cross-compiling
   # https://lists.gnu.org/archive/html/bug-sed/2017-01/msg00001.html
   # https://git.congatec.com/yocto/meta-openembedded/blob/3402bfac6b595c622e4590a8ff5eaaa854e2a2a3/meta-networking/recipes-connectivity/inetutils/inetutils_1.9.1.bb#L44
