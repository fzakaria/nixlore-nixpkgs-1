From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] gupnp_1_6: remove `--timeout-multiplier`
Date: Thu, 21 Nov 2024 03:11:41 +0000
Message-ID: <357752.patch.9fe9c0e585bc@nixpkgs.nixlore.dev>
In-Reply-To: <357752@nixpkgs.nixlore.dev>
References: <357752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357752/commits/9fe9c0e585bc2948c5572d2970d1402f613d943d
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unnecessary as of 54522e10d558fa88e032d24b426ec788d34a70ec.
---
 pkgs/development/libraries/gupnp/1.6.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/development/libraries/gupnp/1.6.nix b/pkgs/development/libraries/gupnp/1.6.nix
index 46714e2e25bd..eb8abeb28953 100644
--- a/pkgs/development/libraries/gupnp/1.6.nix
+++ b/pkgs/development/libraries/gupnp/1.6.nix
@@ -51,11 +51,6 @@ stdenv.mkDerivation rec {
 
   doCheck = true;
 
-  mesonCheckFlags = [
-    # The service-proxy test takes 28s on ofborg, which is too close to the time limit.
-    "--timeout-multiplier" "2"
-  ];
-
   postFixup = ''
     # Cannot be in postInstall, otherwise _multioutDocs hook in preFixup will move right back.
     moveToOutput "share/doc" "$devdoc"
