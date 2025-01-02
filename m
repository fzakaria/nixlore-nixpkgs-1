From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] monero-cli: use latest protobuf, mark cross as broken
Date: Thu, 02 Jan 2025 08:17:48 +0000
Message-ID: <370155.patch.fc29afa6fcfc@nixpkgs.nixlore.dev>
In-Reply-To: <370155@nixpkgs.nixlore.dev>
References: <370155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370155/commits/fc29afa6fcfc60f1ee7402f94b8947c1c92fe717
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/blockchains/monero-cli/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/blockchains/monero-cli/default.nix b/pkgs/applications/blockchains/monero-cli/default.nix
index 0b4f90b2313f..e39d5374b9ad 100644
--- a/pkgs/applications/blockchains/monero-cli/default.nix
+++ b/pkgs/applications/blockchains/monero-cli/default.nix
@@ -23,7 +23,7 @@
   trezorSupport ? true,
   hidapi,
   libusb1,
-  protobuf_21,
+  protobuf,
   udev,
 }:
 
@@ -96,7 +96,7 @@ stdenv.mkDerivation rec {
       python3
       hidapi
       libusb1
-      protobuf_21
+      protobuf
     ]
     ++ lib.optionals (trezorSupport && stdenv.hostPlatform.isLinux) [ udev ];
 
@@ -138,5 +138,7 @@ stdenv.mkDerivation rec {
       rnhmjoj
     ];
     mainProgram = "monero-wallet-cli";
+    # internal build tool generate_translations_header is tricky to compile for the build platform
+    broken = !stdenv.buildPlatform.canExecute stdenv.hostPlatform;
   };
 }
