From: "Michael Bishop" <cleverca22@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] Revert "dogecoin, dogecoind: remove"
Date: Thu, 12 Sep 2024 05:16:24 +0000
Message-ID: <341302.patch.06967c24a673@nixpkgs.nixlore.dev>
In-Reply-To: <341302@nixpkgs.nixlore.dev>
References: <341302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341302/commits/06967c24a6736ddb0adf031d230d2cb0dab1a882
X-GitHub-Login: cleverca22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 3f9a9a4ad6b3d83fa8182554be2a6ca854945a3d.
---
 .../blockchains/dogecoin/default.nix          | 59 +++++++++++++++++++
 pkgs/top-level/aliases.nix                    |  2 -
 pkgs/top-level/all-packages.nix               |  7 +++
 3 files changed, 66 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/applications/blockchains/dogecoin/default.nix

diff --git a/pkgs/applications/blockchains/dogecoin/default.nix b/pkgs/applications/blockchains/dogecoin/default.nix
new file mode 100644
index 000000000000..1c6a7212e2ed
--- /dev/null
+++ b/pkgs/applications/blockchains/dogecoin/default.nix
@@ -0,0 +1,59 @@
+{ lib, stdenv , fetchFromGitHub
+, pkg-config, autoreconfHook
+, db5, openssl, boost, zlib, miniupnpc, libevent
+, protobuf, qtbase ? null
+, wrapQtAppsHook ? null, qttools ? null, qmake ? null, qrencode
+, withGui, withUpnp ? true, withUtils ? true, withWallet ? true
+, withZmq ? true, zeromq, util-linux ? null, Cocoa ? null }:
+
+stdenv.mkDerivation rec {
+  pname = "dogecoin" + lib.optionalString (!withGui) "d";
+  version = "1.14.6";
+
+  src = fetchFromGitHub {
+    owner = "dogecoin";
+    repo = "dogecoin";
+    rev = "v${version}";
+    sha256 = "sha256-PmbmmA2Mq07dwB3cI7A9c/ewtu0I+sWvQT39Yekm/sU=";
+  };
+
+  preConfigure = lib.optionalString withGui ''
+    export LRELEASE=${lib.getDev qttools}/bin/lrelease
+  '';
+
+  nativeBuildInputs = [ pkg-config autoreconfHook util-linux ]
+    ++ lib.optionals withGui [ wrapQtAppsHook qttools ];
+
+  buildInputs = [ openssl protobuf boost zlib libevent ]
+    ++ lib.optionals withGui [ qtbase qrencode ]
+    ++ lib.optionals withUpnp [ miniupnpc ]
+    ++ lib.optionals withWallet [ db5 ]
+    ++ lib.optionals withZmq [ zeromq ]
+    ++ lib.optionals stdenv.isDarwin [ Cocoa ];
+
+  configureFlags = [
+    "--with-incompatible-bdb"
+    "--with-boost-libdir=${boost.out}/lib"
+  ] ++ lib.optionals (!withGui) [ "--with-gui=no" ]
+    ++ lib.optionals (!withUpnp) [ "--without-miniupnpc" ]
+    ++ lib.optionals (!withUtils) [ "--without-utils" ]
+    ++ lib.optionals (!withWallet) [ "--disable-wallet" ]
+    ++ lib.optionals (!withZmq) [ "--disable-zmq" ];
+
+  enableParallelBuilding = true;
+
+  meta = with lib; {
+    description = "Wow, such coin, much shiba, very rich";
+    longDescription = ''
+      Dogecoin is a decentralized, peer-to-peer digital currency that
+      enables you to easily send money online. Think of it as "the
+      internet currency."
+      It is named after a famous Internet meme, the "Doge" - a Shiba Inu dog.
+    '';
+    homepage = "https://www.dogecoin.com/";
+    license = licenses.mit;
+    maintainers = with maintainers; [ edwtjo offline ];
+    platforms = platforms.unix;
+    broken = true;
+  };
+}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 9c7df2a52020..c713e4110cbe 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -341,8 +341,6 @@ mapAliases ({
   docker-machine-kvm = throw "'docker-machine-kvm' has been removed, because 'docker-machine' was archived upstream and removed"; # Added 2023-12-27
   docker-machine-xhyve = throw "'docker-machine-xhyve' has been removed, because 'docker-machine' was archived upstream and removed"; # Added 2023-12-27
   docker-proxy = throw "`docker-proxy` has been merged to the main repo of Moby since Docker 22.06"; # Added 2024-03-14
-  dogecoin = throw "'dogecoin' has been removed, as it was broken and unmaintained"; # Added 2024-03-11
-  dogecoind = throw "'dogecoind' has been removed, as it was broken and unmaintained"; # Added 2024-03-11
   dolphin-emu-beta = dolphin-emu; # Added 2023-02-11
   dolphinEmu = dolphin-emu; # Added 2021-11-10
   dolphinEmuMaster = dolphin-emu-beta; # Added 2021-11-10
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c12c64eac07b..7613cdbf4c76 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -34821,6 +34821,13 @@ with pkgs;
   dcrd = callPackage ../applications/blockchains/dcrd { };
   dcrwallet = callPackage ../applications/blockchains/dcrwallet { };
 
+  dogecoin  = libsForQt5.callPackage ../applications/blockchains/dogecoin {
+    withGui = true;
+  };
+  dogecoind = callPackage ../applications/blockchains/dogecoin {
+    withGui = false;
+  };
+
   eclair = callPackage ../applications/blockchains/eclair { };
 
   electrs = callPackage ../applications/blockchains/electrs {
