From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gettext: set am_cv_func_iconv_works to yes on darwin
Date: Sat, 10 May 2025 05:51:36 +0000
Message-ID: <405793.patch.8cdd90d2e7f7@nixpkgs.nixlore.dev>
In-Reply-To: <405793@nixpkgs.nixlore.dev>
References: <405793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405793/commits/8cdd90d2e7f7cb176bfbe466ebd3c61db2ee10b5
X-GitHub-Login: MisileLab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/gettext/default.nix | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/gettext/default.nix b/pkgs/development/libraries/gettext/default.nix
index 247e84fb3083..e43e44c5ff35 100644
--- a/pkgs/development/libraries/gettext/default.nix
+++ b/pkgs/development/libraries/gettext/default.nix
@@ -95,9 +95,16 @@ stdenv.mkDerivation rec {
     ../../../build-support/setup-hooks/role.bash
     ./gettext-setup-hook.sh
   ];
-  env = {
-    gettextNeedsLdflags = stdenv.hostPlatform.libc != "glibc" && !stdenv.hostPlatform.isMusl;
-  };
+  env =
+    {
+      gettextNeedsLdflags = stdenv.hostPlatform.libc != "glibc" && !stdenv.hostPlatform.isMusl;
+    }
+    // lib.optionalAttrs stdenv.hostPlatform.isDarwin {
+      # macOS iconv implementation is slightly broken since Sonoma
+      # https://github.com/Homebrew/homebrew-core/pull/199639
+      # https://savannah.gnu.org/bugs/index.php?66541
+      am_cv_func_iconv_works = "yes";
+    };
 
   enableParallelBuilding = true;
   enableParallelChecking = false; # fails sometimes
