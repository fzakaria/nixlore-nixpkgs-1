From: "Tobias Mayer" <tobim@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] treewide: zeromq4 -> zeromq
Date: Sat, 19 Oct 2024 10:46:40 +0000
Message-ID: <349742.patch.af3a9bcd2c1a@nixpkgs.nixlore.dev>
In-Reply-To: <349742@nixpkgs.nixlore.dev>
References: <349742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349742/commits/af3a9bcd2c1a19d162d0b328a0c8330423390e9e
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/blockchains/bitcoin-abc/default.nix  | 4 ++--
 pkgs/development/haskell-modules/configuration-nix.nix | 3 ---
 pkgs/development/libraries/ffmpeg/generic.nix          | 4 ++--
 3 files changed, 4 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/blockchains/bitcoin-abc/default.nix b/pkgs/applications/blockchains/bitcoin-abc/default.nix
index d4c96b31232d..a9270da67d9f 100644
--- a/pkgs/applications/blockchains/bitcoin-abc/default.nix
+++ b/pkgs/applications/blockchains/bitcoin-abc/default.nix
@@ -22,7 +22,7 @@
   withGui,
   python3,
   jemalloc,
-  zeromq4,
+  zeromq,
 }:
 
 mkDerivation rec {
@@ -57,7 +57,7 @@ mkDerivation rec {
       python3
       jemalloc
       libnatpmp
-      zeromq4
+      zeromq
       miniupnpc
       util-linux
       protobuf
diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
index f9e811106f20..649a70b1c310 100644
--- a/pkgs/development/haskell-modules/configuration-nix.nix
+++ b/pkgs/development/haskell-modules/configuration-nix.nix
@@ -155,9 +155,6 @@ self: super: builtins.intersectAttrs super {
   # fix errors caused by hardening flags
   epanet-haskell = disableHardening ["format"] super.epanet-haskell;
 
-  # Link the proper version.
-  zeromq4-haskell = super.zeromq4-haskell.override { zeromq = pkgs.zeromq4; };
-
   # cabal2nix incorrectly resolves this to pkgs.zip (could be improved over there).
   streamly-zip = super.streamly-zip.override { zip = pkgs.libzip; };
 
diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
index 33cebfb2a9a3..6161b109e63b 100644
--- a/pkgs/development/libraries/ffmpeg/generic.nix
+++ b/pkgs/development/libraries/ffmpeg/generic.nix
@@ -333,7 +333,7 @@
 , xeve
 , xvidcore
 , xz
-, zeromq4
+, zeromq
 , zimg
 , zlib
 , zvbi
@@ -835,7 +835,7 @@ stdenv.mkDerivation (finalAttrs: {
   ++ optionals withXvid [ xvidcore ]
   ++ optionals withZimg [ zimg ]
   ++ optionals withZlib [ zlib ]
-  ++ optionals withZmq [ zeromq4 ]
+  ++ optionals withZmq [ zeromq ]
   ++ optionals withZvbi [ zvbi ]
   ;
 
