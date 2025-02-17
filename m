From: "Fernando Rodrigues" <alpha@sigmasquadron.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/networkd: add new options introduced in systemd 257
Date: Mon, 17 Feb 2025 21:56:57 +0000
Message-ID: <382953.patch.cf4c8e97ad99@nixpkgs.nixlore.dev>
In-Reply-To: <382953@nixpkgs.nixlore.dev>
References: <382953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382953/commits/cf4c8e97ad99b24d3169c8d7e012abbe8ea83a3f
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Wireguard public key can now be read from a file.

Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>
---
 nixos/modules/system/boot/networkd.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/system/boot/networkd.nix b/nixos/modules/system/boot/networkd.nix
index 6a63808cf2e4..1b0e220bd31f 100644
--- a/nixos/modules/system/boot/networkd.nix
+++ b/nixos/modules/system/boot/networkd.nix
@@ -437,6 +437,7 @@ let
         (assertKeyIsSystemdCredential "PresharedKey")
         (assertOnlyFields [
           "PublicKey"
+          "PublicKeyFile"
           "PresharedKey"
           "PresharedKeyFile"
           "AllowedIPs"
