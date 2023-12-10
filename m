From: =?utf-8?q?Markus_L=C3=A4ll?= <markus.l2ll@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/13] fixup! Add package simplex-chat
Date: Sun, 10 Dec 2023 01:04:48 +0000
Message-ID: <273238.patch.650c48950634@nixpkgs.nixlore.dev>
In-Reply-To: <273238@nixpkgs.nixlore.dev>
References: <273238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273238/commits/650c48950634f0a5cfa27bc8dfba92455891aa3d
X-GitHub-Login: eyeinsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/simplex-chat/package.nix | 45 +++++++++---------------
 1 file changed, 17 insertions(+), 28 deletions(-)

diff --git a/pkgs/by-name/si/simplex-chat/package.nix b/pkgs/by-name/si/simplex-chat/package.nix
index ddbb54aa0983..1a5a3ac5f6dd 100644
--- a/pkgs/by-name/si/simplex-chat/package.nix
+++ b/pkgs/by-name/si/simplex-chat/package.nix
@@ -33,36 +33,25 @@ let
     rev = "f5525b755ff2418e6e6ecc69e877363b0d0bcaeb";
     sha256 = "sha256-ZiG0vBtm8FZW1Lpe6zJnBMkzfq0iiEtjShXudwgA3Ts=";
   };
-
-  pkgs = import <nixpkgs> {
-    config = {
-      packageOverrides = pkgs: rec {
-        haskell = pkgs.haskell // {
-          packages = pkgs.haskell.packages // {
-            "${compiler}" = pkgs.haskell.packages."${compiler}".override {
-              overrides = self: super: {
-                direct-sqlcipher = self.callCabal2nix "direct-sqlcipher" git_direct-sqlcipher {};
-                sqlcipher-simple = hlib.dontCheck (self.callCabal2nix "sqlcipher-simple" git_sqlcipher-simple {});
-                simplexmq = hlib.dontCheck (hlib.doJailbreak (self.callCabal2nix "simplexmq" git_simplexmq {}));
-                cryptostore = hlib.dontCheck super.cryptostore;
-                aeson = hlib.dontCheck (self.callCabal2nix "aeson" git_aeson {});
-                aeson-pretty = super.aeson-pretty_0_8_10;
-                vector = hlib.doJailbreak super.vector;
-                attoparsec-aeson = super.attoparsec-aeson_2_2_0_1;
-                http2 = self.callCabal2nix "http2" git_http2 {};
-                socks = self.callCabal2nix "socks" git_hs-socks {};
-              };
-            };
-          };
-        };
-      };
-    };
-  };
-
   git_simplex-chat = simplexGit "simplex-chat"
     "eabe17a88ed0ac12a59445cbc0c688821013442d"
     "sha256-yzLKMlpSSrxsVvLwud+vJRGCI29drpZ8QtvLqhfi9fY=";
-  simplex-chat = pkgs.haskell.packages.${compiler}.callCabal2nix name git_simplex-chat {};
+
+  haskellOverrides = self: super: {
+    direct-sqlcipher = self.callCabal2nix "direct-sqlcipher" git_direct-sqlcipher {};
+    sqlcipher-simple = hlib.dontCheck (self.callCabal2nix "sqlcipher-simple" git_sqlcipher-simple {});
+    simplexmq = hlib.dontCheck (hlib.doJailbreak (self.callCabal2nix "simplexmq" git_simplexmq {}));
+    cryptostore = hlib.dontCheck super.cryptostore;
+    aeson = hlib.dontCheck (self.callCabal2nix "aeson" git_aeson {});
+    aeson-pretty = super.aeson-pretty_0_8_10;
+    vector = hlib.doJailbreak super.vector;
+    attoparsec-aeson = super.attoparsec-aeson_2_2_0_1;
+    http2 = self.callCabal2nix "http2" git_http2 {};
+    socks = self.callCabal2nix "socks" git_hs-socks {};
+    simplex-chat = self.callCabal2nix name git_simplex-chat {};
+  };
+
+  hp = pkgs.haskell.packages."${compiler}".extend haskellOverrides;
 
   meta = with lib; {
     mainProgram = "simplex-chat";
@@ -73,4 +62,4 @@ let
     maintainers = [ maintainers.eyeinsky ];
   };
 
-in hlib.doJailbreak simplex-chat
+in hlib.doJailbreak hp.simplex-chat
