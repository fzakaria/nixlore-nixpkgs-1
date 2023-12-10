From: =?utf-8?q?Markus_L=C3=A4ll?= <markus.l2ll@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/13] Improve vendoring (only a bit)
Date: Sun, 10 Dec 2023 01:04:58 +0000
Message-ID: <273238.patch.afd1ba065e7e@nixpkgs.nixlore.dev>
In-Reply-To: <273238@nixpkgs.nixlore.dev>
References: <273238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273238/commits/afd1ba065e7ec8416151f6f1d038c5647064dd0c
X-GitHub-Login: eyeinsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/misc/haskell/simplex-chat.nix | 20 ++++++----
 .../misc/haskell/simplex-chat/http2.nix       | 37 -------------------
 2 files changed, 12 insertions(+), 45 deletions(-)
 delete mode 100644 pkgs/development/misc/haskell/simplex-chat/http2.nix

diff --git a/pkgs/development/misc/haskell/simplex-chat.nix b/pkgs/development/misc/haskell/simplex-chat.nix
index b22d4bb6cc1c..61a15f127cf9 100644
--- a/pkgs/development/misc/haskell/simplex-chat.nix
+++ b/pkgs/development/misc/haskell/simplex-chat.nix
@@ -6,16 +6,20 @@ let
   hlib = haskell.lib;
 
   haskellOverrides = self: super: {
-    direct-sqlcipher = self.callPackage ./simplex-chat/direct-sqlcipher.nix {};
-    sqlcipher-simple = hlib.dontCheck (self.callPackage ./simplex-chat/sqlcipher-simple.nix {});
+    # original
     simplexmq = hlib.dontCheck (hlib.doJailbreak (self.callPackage ./simplex-chat/simplexmq.nix {}));
-    cryptostore = hlib.dontCheck super.cryptostore;
-    aeson = hlib.dontCheck (self.callPackage ./simplex-chat/aeson.nix {});
-    aeson-pretty = super.aeson-pretty_0_8_10;
-    vector = hlib.doJailbreak super.vector;
+
+    # specific versions, already in the package set
     attoparsec-aeson = super.attoparsec-aeson_2_2_0_1;
-    http2 = self.callPackage ./simplex-chat/http2.nix {};
-    socks = self.callPackage ./simplex-chat/hs-socks.nix {};
+    http2 = self.http2_4_2_2;
+    aeson-pretty = super.aeson-pretty_0_8_10;
+
+    # forks
+    direct-sqlcipher = self.callPackage ./simplex-chat/direct-sqlcipher.nix {}; # https://github.com/IreneKnapp/direct-sqlite
+    sqlcipher-simple = hlib.dontCheck (self.callPackage ./simplex-chat/sqlcipher-simple.nix {}); # https://github.com/nurpax/sqlite-simple
+    aeson = self.callPackage ./simplex-chat/aeson.nix {}; # https://github.com/haskell/aeson
+    socks = self.callPackage ./simplex-chat/hs-socks.nix {}; # https://github.com/vincenthz/hs-socks, unmaintained, archived by the original author
+
     simplex-chat = self.callPackage ./simplex-chat/simplex-chat.nix {};
   };
 
diff --git a/pkgs/development/misc/haskell/simplex-chat/http2.nix b/pkgs/development/misc/haskell/simplex-chat/http2.nix
deleted file mode 100644
index f30346a140af..000000000000
--- a/pkgs/development/misc/haskell/simplex-chat/http2.nix
+++ /dev/null
@@ -1,37 +0,0 @@
-{ mkDerivation, aeson, aeson-pretty, array, async, base
-, base16-bytestring, bytestring, case-insensitive, containers
-, crypton, directory, fetchgit, filepath, gauge, Glob, hspec
-, hspec-discover, http-types, lib, network, network-byte-order
-, network-control, network-run, random, stm, text, time-manager
-, typed-process, unix-time, unliftio, unordered-containers, vector
-}:
-mkDerivation {
-  pname = "http2";
-  version = "5.0.0";
-  src = fetchgit {
-    url = "https://github.com/kazu-yamamoto/http2";
-    sha256 = "sha256-ZiG0vBtm8FZW1Lpe6zJnBMkzfq0iiEtjShXudwgA3Ts=";
-    rev = "f5525b755ff2418e6e6ecc69e877363b0d0bcaeb";
-    fetchSubmodules = true;
-  };
-  isLibrary = true;
-  isExecutable = true;
-  libraryHaskellDepends = [
-    array async base bytestring case-insensitive containers http-types
-    network network-byte-order network-control stm time-manager
-    unix-time unliftio
-  ];
-  testHaskellDepends = [
-    aeson aeson-pretty async base base16-bytestring bytestring crypton
-    directory filepath Glob hspec http-types network network-byte-order
-    network-run random text typed-process unordered-containers vector
-  ];
-  testToolDepends = [ hspec-discover ];
-  benchmarkHaskellDepends = [
-    array base bytestring case-insensitive containers gauge
-    network-byte-order stm
-  ];
-  homepage = "https://github.com/kazu-yamamoto/http2";
-  description = "HTTP/2 library";
-  license = lib.licenses.bsd3;
-}
