From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] libjaylink: Enable nix-update-script
Date: Mon, 03 Feb 2025 22:11:43 +0000
Message-ID: <379195.patch.defe770f05b3@nixpkgs.nixlore.dev>
In-Reply-To: <379195@nixpkgs.nixlore.dev>
References: <379195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379195/commits/defe770f05b385f564f2a08e6fa1d512c61b5a98
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 pkgs/by-name/li/libjaylink/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/li/libjaylink/package.nix b/pkgs/by-name/li/libjaylink/package.nix
index 59f821dff7dd..7445e4e02e64 100644
--- a/pkgs/by-name/li/libjaylink/package.nix
+++ b/pkgs/by-name/li/libjaylink/package.nix
@@ -3,6 +3,7 @@
   fetchFromGitLab,
   lib,
   libusb1,
+  nix-update-script,
   pkg-config,
   stdenv,
 }:
@@ -33,6 +34,8 @@ stdenv.mkDerivation rec {
     install -Dm644 contrib/99-libjaylink.rules $out/lib/udev/rules.d/libjaylink.rules
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = with lib; {
     homepage = "https://gitlab.zapb.de/libjaylink/libjaylink";
     description = "libjaylink is a shared library written in C to access SEGGER J-Link and compatible devices";
