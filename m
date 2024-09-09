From: "Pavol Rusnak" <pavol@rusnak.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] monero-{cli,gui}: require udev only on Linux
Date: Mon, 09 Sep 2024 09:52:08 +0000
Message-ID: <340729.patch.83a8e7428382@nixpkgs.nixlore.dev>
In-Reply-To: <340729@nixpkgs.nixlore.dev>
References: <340729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340729/commits/83a8e7428382eec13a4ecd940c265b5702181b2e
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/blockchains/monero-cli/default.nix | 2 ++
 pkgs/applications/blockchains/monero-gui/default.nix | 2 ++
 2 files changed, 4 insertions(+)

diff --git a/pkgs/applications/blockchains/monero-cli/default.nix b/pkgs/applications/blockchains/monero-cli/default.nix
index 98b9deb79222..7a1069357278 100644
--- a/pkgs/applications/blockchains/monero-cli/default.nix
+++ b/pkgs/applications/blockchains/monero-cli/default.nix
@@ -92,6 +92,8 @@ stdenv.mkDerivation rec {
       hidapi
       libusb1
       protobuf_21
+    ]
+    ++ lib.optionals (trezorSupport && stdenv.isLinux) [
       udev
     ];
 
diff --git a/pkgs/applications/blockchains/monero-gui/default.nix b/pkgs/applications/blockchains/monero-gui/default.nix
index d4495a4a9b34..7a8f5d4c26cb 100644
--- a/pkgs/applications/blockchains/monero-gui/default.nix
+++ b/pkgs/applications/blockchains/monero-gui/default.nix
@@ -79,6 +79,8 @@ stdenv.mkDerivation rec {
       libusb1
       protobuf_21
       python3
+    ]
+    ++ lib.optionals (trezorSupport && stdenv.isLinux) [
       udev
     ];
 
