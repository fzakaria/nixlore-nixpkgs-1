From: "Alexandre Esteves" <alexfmpe@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 39/81] haskellPackages.http-reverse-proxy: disable tests on darwin
Date: Thu, 07 Nov 2024 16:49:33 +0000
Message-ID: <354270.patch.d51b1767a358@nixpkgs.nixlore.dev>
In-Reply-To: <354270@nixpkgs.nixlore.dev>
References: <354270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354270/commits/d51b1767a3583e92962357fa0950a6b07a9ec6ca
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-darwin.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-darwin.nix b/pkgs/development/haskell-modules/configuration-darwin.nix
index 946937a6c7fa..18ea8a3aef30 100644
--- a/pkgs/development/haskell-modules/configuration-darwin.nix
+++ b/pkgs/development/haskell-modules/configuration-darwin.nix
@@ -382,7 +382,8 @@ self: super: ({
     '';
   }) super.di-core;
 
-  # Requires /usr/bin/security which breaks sandbox
+  # Require /usr/bin/security which breaks sandbox
+  http-reverse-proxy = dontCheck super.http-reverse-proxy;
   servant-auth-server = dontCheck super.servant-auth-server;
 
 } // lib.optionalAttrs pkgs.stdenv.hostPlatform.isAarch64 {  # aarch64-darwin
