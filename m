From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] taler-twister: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 05:58:47 +0000
Message-ID: <601174.patch.e84bea164d93@nixpkgs.nixlore.dev>
In-Reply-To: <601174@nixpkgs.nixlore.dev>
References: <601174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601174/commits/e84bea164d93791af84576835d07ba0d4158a028
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 2e15003ecef6c8d695feb282e9bfe934ad4ede62)
---
 pkgs/by-name/ta/taler-twister/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/ta/taler-twister/package.nix b/pkgs/by-name/ta/taler-twister/package.nix
index aa6deebf8cd2..5829fcecc3b2 100644
--- a/pkgs/by-name/ta/taler-twister/package.nix
+++ b/pkgs/by-name/ta/taler-twister/package.nix
@@ -22,6 +22,9 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-ir+kU9bCWwhqR88hmNHB5cm1DXOQowI5y6GdhWpX/L0=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     autoreconfHook
     pkg-config
@@ -36,6 +39,12 @@ stdenv.mkDerivation (finalAttrs: {
     libsodium
   ];
 
+  # Paths of curl-config and libgcrypt-config, which strictDeps keeps off PATH
+  configureFlags = [
+    "--with-libcurl=${lib.getDev curl}"
+    "--with-libgcrypt-prefix=${lib.getDev libgcrypt}"
+  ];
+
   doInstallCheck = true;
 
   meta = {
