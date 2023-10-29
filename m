From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/18] nodejs_14: drop manual override of libc++
Date: Sun, 29 Oct 2023 03:54:22 +0000
Message-ID: <264091.patch.d1cfea5505bc@nixpkgs.nixlore.dev>
In-Reply-To: <264091@nixpkgs.nixlore.dev>
References: <264091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264091/commits/d1cfea5505bcefc37f81c0b6dc0e631cb7752c85
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/web/nodejs/v14.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/development/web/nodejs/v14.nix b/pkgs/development/web/nodejs/v14.nix
index c2d5d58bea78..9954661a934d 100644
--- a/pkgs/development/web/nodejs/v14.nix
+++ b/pkgs/development/web/nodejs/v14.nix
@@ -5,10 +5,7 @@ let
   # Use an older version of clang with the current libc++ for compatibility (e.g., with icu).
   ensureCompatibleCC = packages:
     if packages.stdenv.cc.isClang && lib.versionAtLeast (lib.getVersion packages.stdenv.cc.cc) "16"
-      then overrideCC packages.llvmPackages_15.stdenv (packages.llvmPackages_15.stdenv.cc.override {
-        inherit (packages.llvmPackages) libcxx;
-        extraPackages = [ packages.llvmPackages.libcxxabi ];
-      })
+      then packages.llvmPackages_15.stdenv
       else packages.stdenv;
 
   buildNodejs = callPackage ./nodejs.nix {
