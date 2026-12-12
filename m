From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] taler-wallet-core: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 00:13:00 +0000
Message-ID: <601092.patch.28d1525f41a7@nixpkgs.nixlore.dev>
In-Reply-To: <601092@nixpkgs.nixlore.dev>
References: <601092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601092/commits/28d1525f41a771fdc0e14acf55a79f5f38d91491
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/taler-wallet-core/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ta/taler-wallet-core/package.nix b/pkgs/by-name/ta/taler-wallet-core/package.nix
index 524e16a030f6..63494663bd29 100644
--- a/pkgs/by-name/ta/taler-wallet-core/package.nix
+++ b/pkgs/by-name/ta/taler-wallet-core/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   stdenv,
+  coreutils,
   esbuild,
   buildGoModule,
   fetchFromGitHub,
@@ -59,6 +60,9 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-ZoxAZ5f3Szz2goGOE5yn/aCZ5fuhDt1owZ/o1kvX7d0=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     customPython
     nodejs-slim_24
@@ -71,6 +75,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
+    coreutils # Shebang of taler-harness.mjs (env -S)
     nodejs-slim_24
   ];
 
