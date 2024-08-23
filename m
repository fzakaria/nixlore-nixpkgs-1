From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 049/100] stdenv/freebsd: rsync with --safe-links
Date: Fri, 23 Aug 2024 00:51:32 +0000
Message-ID: <336654.patch.90bf0c5119bd@nixpkgs.nixlore.dev>
In-Reply-To: <336654@nixpkgs.nixlore.dev>
References: <336654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336654/commits/90bf0c5119bd27b436ec8ab2dab8d689528547be
X-GitHub-Login: Jahn16
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This discarss links with absolute paths, which are useless for the
bootstrap tools.
---
 pkgs/stdenv/freebsd/make-bootstrap-tools.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/stdenv/freebsd/make-bootstrap-tools.nix b/pkgs/stdenv/freebsd/make-bootstrap-tools.nix
index fe133eb72a56..91980364167c 100644
--- a/pkgs/stdenv/freebsd/make-bootstrap-tools.nix
+++ b/pkgs/stdenv/freebsd/make-bootstrap-tools.nix
@@ -15,7 +15,7 @@
         rm -f $base/nix-support/propagated-build-inputs
         for f in $requisites; do
           cd $f
-          rsync --chmod="+w" -av . $base
+          rsync --safe-links --chmod="+w" -av . $base
         done
         cd $base
 
