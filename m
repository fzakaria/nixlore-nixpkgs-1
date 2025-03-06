From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flite: fix build for FreeBSD
Date: Thu, 06 Mar 2025 06:55:00 +0000
Message-ID: <387513.patch.e4f49a31dae2@nixpkgs.nixlore.dev>
In-Reply-To: <387513@nixpkgs.nixlore.dev>
References: <387513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387513/commits/e4f49a31dae26c436e6d9ad397eec88427a2fd11
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flite/package.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fl/flite/package.nix b/pkgs/by-name/fl/flite/package.nix
index 514ded67728a..641697bf286a 100644
--- a/pkgs/by-name/fl/flite/package.nix
+++ b/pkgs/by-name/fl/flite/package.nix
@@ -31,14 +31,20 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-Tq5pyg3TiQt8CPqGXTyLOaGgaeLTmPp+Duw3+2VAF9g=";
   };
 
-  # https://github.com/festvox/flite/pull/60.
-  # Replaces `ar` with `$(AR)` in config/common_make_rules.
-  # Improves cross-compilation compatibility.
   patches = [
+    # https://github.com/festvox/flite/pull/60.
+    # Replaces `ar` with `$(AR)` in config/common_make_rules.
+    # Improves cross-compilation compatibility.
     (fetchpatch {
       url = "https://github.com/festvox/flite/commit/54c65164840777326bbb83517568e38a128122ef.patch";
       hash = "sha256-hvKzdX7adiqd9D+9DbnfNdqEULg1Hhqe1xElYxNM1B8=";
     })
+    # patch missing bsd conditions in configure
+    (fetchpatch {
+      url = "https://raw.githubusercontent.com/freebsd/freebsd-ports/0d316feccaf89c1bd804d6001274426a7135c93a/audio/flite/files/patch-configure";
+      hash = "sha256-D2wOtmHFcuA8JRtIds03yPrBGtMuhLJHuufEQdpcB58=";
+      extraPrefix = "";
+    })
   ];
 
   buildInputs = lib.optional stdenv.hostPlatform.isLinux (
