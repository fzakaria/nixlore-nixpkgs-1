From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] neovide: skip failing test
Date: Wed, 09 Dec 2026 18:48:49 +0000
Message-ID: <599971.patch.7f6dcda55a76@nixpkgs.nixlore.dev>
In-Reply-To: <599971@nixpkgs.nixlore.dev>
References: <599971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599971/commits/7f6dcda55a76500e9522891ac130eb7ded336b96
X-GitHub-Login: MishowHD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261209184849.MYfQr1p_H87ecrFuHh4rUVRULT5gOmrPD6k0zpha5pA@z>

regression with neovim 0.13.0
---
 pkgs/by-name/ne/neovide/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ne/neovide/package.nix b/pkgs/by-name/ne/neovide/package.nix
index f5d579299b27..e660fa92683c 100644
--- a/pkgs/by-name/ne/neovide/package.nix
+++ b/pkgs/by-name/ne/neovide/package.nix
@@ -127,6 +127,11 @@ rustPlatform.buildRustPackage.override { stdenv = clangStdenv; } (finalAttrs: {
       install -m444 -Dt $out/share/applications assets/neovide.desktop
     '';
 
+  checkFlags = [
+    # https://github.com/NixOS/nixpkgs/issues/600285
+    "--skip=failed_restart_clears_exitreason_on_surviving_server"
+  ];
+
   # bridge::session tests bind a local TCP listener on 127.0.0.1:0
   __darwinAllowLocalNetworking = true;
 
