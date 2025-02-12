From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] jq: remove configuration slated for removal in 1.7
Date: Wed, 12 Feb 2025 22:56:55 +0000
Message-ID: <381583.patch.a779dba38abf@nixpkgs.nixlore.dev>
In-Reply-To: <381583@nixpkgs.nixlore.dev>
References: <381583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381583/commits/a779dba38abfde33b798cd2ff7be450e2d0b72c2
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jq/jq/package.nix | 9 ---------
 1 file changed, 9 deletions(-)

diff --git a/pkgs/by-name/jq/jq/package.nix b/pkgs/by-name/jq/jq/package.nix
index 900ba869f352..54f61868ea15 100644
--- a/pkgs/by-name/jq/jq/package.nix
+++ b/pkgs/by-name/jq/jq/package.nix
@@ -54,15 +54,6 @@ stdenv.mkDerivation rec {
     bison
   ];
 
-  # Darwin requires _REENTRANT be defined to use functions like `lgamma_r`.
-  # Otherwise, configure will detect that they’re in libm, but the build will fail
-  # with clang 16+ due to calls to undeclared functions.
-  # This is fixed upstream and can be removed once jq is updated (to 1.7 or an unstable release).
-  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.hostPlatform.isDarwin (toString [
-    "-D_REENTRANT=1"
-    "-D_DARWIN_C_SOURCE=1"
-  ]);
-
   configureFlags =
     [
       "--bindir=\${bin}/bin"
