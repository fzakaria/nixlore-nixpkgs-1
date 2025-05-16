From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] taler-wallet-core: correct broken condition
Date: Fri, 16 May 2025 01:45:48 +0000
Message-ID: <407498.patch.60dc5e4821cd@nixpkgs.nixlore.dev>
In-Reply-To: <407498@nixpkgs.nixlore.dev>
References: <407498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407498/commits/60dc5e4821cd12db18f9a8f0b5ab817630db1554
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/taler-wallet-core/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ta/taler-wallet-core/package.nix b/pkgs/by-name/ta/taler-wallet-core/package.nix
index 815f77cbae09..956bfb5117be 100644
--- a/pkgs/by-name/ta/taler-wallet-core/package.nix
+++ b/pkgs/by-name/ta/taler-wallet-core/package.nix
@@ -105,6 +105,6 @@ stdenv.mkDerivation (finalAttrs: {
     platforms = lib.platforms.linux;
     mainProgram = "taler-wallet-cli";
     # ./configure doesn't understand --build / --host
-    broken = stdenv.buildPlatform != stdenv.hostPlatform;
+    broken = stdenv.buildPlatform.config != stdenv.hostPlatform.config;
   };
 })
