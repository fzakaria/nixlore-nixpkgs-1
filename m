From: =?utf-8?q?Markus_L=C3=A4ll?= <markus.l2ll@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/13] Add package simplex-chat
Date: Sun, 10 Dec 2023 01:04:47 +0000
Message-ID: <273238.patch.112d453b8e21@nixpkgs.nixlore.dev>
In-Reply-To: <273238@nixpkgs.nixlore.dev>
References: <273238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273238/commits/112d453b8e21c68942eaf6accd602d4fedafd2ee
X-GitHub-Login: eyeinsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/simplex-chat/package.nix | 76 ++++++++++++++++++++++++
 1 file changed, 76 insertions(+)
 create mode 100644 pkgs/by-name/si/simplex-chat/package.nix

diff --git a/pkgs/by-name/si/simplex-chat/package.nix b/pkgs/by-name/si/simplex-chat/package.nix
new file mode 100644
index 000000000000..ddbb54aa0983
--- /dev/null
+++ b/pkgs/by-name/si/simplex-chat/package.nix
@@ -0,0 +1,76 @@
+{ pkgs, lib, ... }:
+
+let
+  name = "simplex-chat";
+  compiler = "ghc96";
+  hlib = pkgs.haskell.lib;
+
+  # helper to add git repo from simplex-chat org
+  simplexGit = name: rev: sha: pkgs.fetchFromGitHub {
+    owner = "simplex-chat"; repo = name;
+    rev = rev;
+    sha256 = sha;
+  };
+
+  git_simplexmq = simplexGit "simplexmq"
+    "757b7eec81341d8560a326deab303bb6fb6a26a3"
+    "sha256-gDjuzkg8eDuXDeo8ebYHJ1oRzWsdM+sEQINs9P3tFk8=";
+  git_hs-socks = simplexGit "hs-socks"
+    "a30cc7a79a08d8108316094f8f2f82a0c5e1ac51"
+    "sha256-aEgouR5om+yElV5efcsLi+4plvq7qimrOTOkd7LdWnk=";
+  git_direct-sqlcipher = simplexGit "direct-sqlcipher"
+    "f814ee68b16a9447fbb467ccc8f29bdd3546bfd9"
+    "sha256-9/K1pnUnUTLj6OV5neQF6bDrQvtgi0a4VekJQuuGPE4=";
+  git_sqlcipher-simple = simplexGit "sqlcipher-simple"
+    "a46bd361a19376c5211f1058908fc0ae6bf42446"
+    "sha256-9JV2odagCkUWUGEe8dWmqHfjcBmn6rf6FAEBhxo6Gfw=";
+  git_aeson = simplexGit "aeson"
+    "aab7b5a14d6c5ea64c64dcaee418de1bb00dcc2b"
+    "sha256-OTuJENv5I+9bWy6crllDm1lhkncmye33SCiqh1Sb50s=";
+  git_http2 = pkgs.fetchFromGitHub {
+    owner = "kazu-yamamoto";
+    repo = "http2";
+    rev = "f5525b755ff2418e6e6ecc69e877363b0d0bcaeb";
+    sha256 = "sha256-ZiG0vBtm8FZW1Lpe6zJnBMkzfq0iiEtjShXudwgA3Ts=";
+  };
+
+  pkgs = import <nixpkgs> {
+    config = {
+      packageOverrides = pkgs: rec {
+        haskell = pkgs.haskell // {
+          packages = pkgs.haskell.packages // {
+            "${compiler}" = pkgs.haskell.packages."${compiler}".override {
+              overrides = self: super: {
+                direct-sqlcipher = self.callCabal2nix "direct-sqlcipher" git_direct-sqlcipher {};
+                sqlcipher-simple = hlib.dontCheck (self.callCabal2nix "sqlcipher-simple" git_sqlcipher-simple {});
+                simplexmq = hlib.dontCheck (hlib.doJailbreak (self.callCabal2nix "simplexmq" git_simplexmq {}));
+                cryptostore = hlib.dontCheck super.cryptostore;
+                aeson = hlib.dontCheck (self.callCabal2nix "aeson" git_aeson {});
+                aeson-pretty = super.aeson-pretty_0_8_10;
+                vector = hlib.doJailbreak super.vector;
+                attoparsec-aeson = super.attoparsec-aeson_2_2_0_1;
+                http2 = self.callCabal2nix "http2" git_http2 {};
+                socks = self.callCabal2nix "socks" git_hs-socks {};
+              };
+            };
+          };
+        };
+      };
+    };
+  };
+
+  git_simplex-chat = simplexGit "simplex-chat"
+    "eabe17a88ed0ac12a59445cbc0c688821013442d"
+    "sha256-yzLKMlpSSrxsVvLwud+vJRGCI29drpZ8QtvLqhfi9fY=";
+  simplex-chat = pkgs.haskell.packages.${compiler}.callCabal2nix name git_simplex-chat {};
+
+  meta = with lib; {
+    mainProgram = "simplex-chat";
+    homepage = "https://simplex.chat";
+    description = "Command line version of SimpleX Chat.";
+    platforms = platforms.unix;
+    license = licenses.agpl3;
+    maintainers = [ maintainers.eyeinsky ];
+  };
+
+in hlib.doJailbreak simplex-chat
