From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] libnvme: Enable nix update script
Date: Fri, 21 Feb 2025 03:15:22 +0000
Message-ID: <383830.patch.52b6c0325a68@nixpkgs.nixlore.dev>
In-Reply-To: <383830@nixpkgs.nixlore.dev>
References: <383830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383830/commits/52b6c0325a68d5d67c2fd0df2ed51de5980640f7
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 pkgs/by-name/li/libnvme/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/li/libnvme/package.nix b/pkgs/by-name/li/libnvme/package.nix
index 3c898afb8a8d..2259a152cdc3 100644
--- a/pkgs/by-name/li/libnvme/package.nix
+++ b/pkgs/by-name/li/libnvme/package.nix
@@ -13,6 +13,7 @@
   stdenv,
   swig,
   systemd,
+  nix-update-script,
   # ImportError: cannot import name 'mlog' from 'mesonbuild'
   withDocs ? stdenv.buildPlatform.canExecute stdenv.hostPlatform,
 }:
@@ -66,6 +67,8 @@ stdenv.mkDerivation (finalAttrs: {
   # mocked ioctl conflicts with the musl one: https://github.com/NixOS/nixpkgs/pull/263768#issuecomment-1782877974
   doCheck = !stdenv.hostPlatform.isMusl;
 
+  passthru.updateScript = nix-update-script { };
+
   meta = with lib; {
     description = "C Library for NVM Express on Linux";
     homepage = "https://github.com/linux-nvme/libnvme";
