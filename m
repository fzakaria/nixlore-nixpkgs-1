From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 42/56] oama: ignore erroneous references on aarch64-darwin
Date: Mon, 19 Aug 2024 22:34:21 +0000
Message-ID: <335932.patch.6cc8c10fe019@nixpkgs.nixlore.dev>
In-Reply-To: <335932@nixpkgs.nixlore.dev>
References: <335932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335932/commits/6cc8c10fe01947a2c6d59b3a4c8b176953fc5941
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The use of the Paths_ module causes erroneous references on
aarch64-darwin (due to a lack of dead code elimination), so we can't use
justStaticExecutables.

See #318013.
---
 pkgs/by-name/oa/oama/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/oa/oama/package.nix b/pkgs/by-name/oa/oama/package.nix
index c408ef4e87f8..e938805bac86 100644
--- a/pkgs/by-name/oa/oama/package.nix
+++ b/pkgs/by-name/oa/oama/package.nix
@@ -2,6 +2,7 @@
   haskell,
   haskellPackages,
   lib,
+  stdenv,
 }:
 let
   inherit (haskell.lib.compose) overrideCabal justStaticExecutables;
@@ -25,5 +26,7 @@ let
 in
 lib.pipe raw-pkg [
   (overrideCabal overrides)
-  justStaticExecutables
+  # FIXME: eliminate all erroneous references on aarch64-darwin manually,
+  # see https://github.com/NixOS/nixpkgs/issues/318013
+  (if stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64 then lib.id else justStaticExecutables)
 ]
