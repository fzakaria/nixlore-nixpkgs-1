From: "sudoforge" <no-reply@sudoforge.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 082/100] trezor-suite: mark as broken
Date: Fri, 01 Mar 2024 07:52:29 +0000
Message-ID: <292498.patch.2beb7de23e38@nixpkgs.nixlore.dev>
In-Reply-To: <292498@nixpkgs.nixlore.dev>
References: <292498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292498/commits/2beb7de23e38e81a0b2948a32243a1b958ca81dc
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change marks `trezor-suite` as broken, as the application is unable
to connect to a hardware wallet.

Ref: nixos/nixpkgs#281975
---
 pkgs/applications/blockchains/trezor-suite/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/applications/blockchains/trezor-suite/default.nix b/pkgs/applications/blockchains/trezor-suite/default.nix
index 328e423535f3..a633694df2e0 100644
--- a/pkgs/applications/blockchains/trezor-suite/default.nix
+++ b/pkgs/applications/blockchains/trezor-suite/default.nix
@@ -53,6 +53,9 @@ appimageTools.wrapType2 rec {
   '';
 
   meta = with lib; {
+    # trezor-suite fails to detect a connected hardware wallet
+    # ref: https://github.com/NixOS/nixpkgs/issues/281975
+    broken = true;
     description = "Trezor Suite - Desktop App for managing crypto";
     homepage = "https://suite.trezor.io";
     changelog = "https://github.com/trezor/trezor-suite/releases/tag/v${version}";
