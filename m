From: "Philipp Schuster" <philipp.schuster@cyberus-technology.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/dnscrypt-proxy: increase priority of networking.nameservers configuration
Date: Tue, 28 Jan 2025 15:22:57 +0000
Message-ID: <377577.patch.18aaed5592ad@nixpkgs.nixlore.dev>
In-Reply-To: <377577@nixpkgs.nixlore.dev>
References: <377577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377577/commits/18aaed5592adcd2ad9d8be0029c0b80abdc719ca
X-GitHub-Login: phip1611
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMHO, the old behaviour is a pitfall. Something in my configuration has set this
to a different value, and then it took me some time to figure out what's going on.

I don't see a benefit here of using `lib.mkDefault`, as we need this setting for
dnscrypt-proxy2 to work.

Signed-off-by: Philipp Schuster <philipp.schuster@cyberus-technology.de>
---
 nixos/modules/services/networking/dnscrypt-proxy2.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/nixos/modules/services/networking/dnscrypt-proxy2.nix b/nixos/modules/services/networking/dnscrypt-proxy2.nix
index 273d0b3a6bbb..88fe2a041cb9 100644
--- a/nixos/modules/services/networking/dnscrypt-proxy2.nix
+++ b/nixos/modules/services/networking/dnscrypt-proxy2.nix
@@ -75,8 +75,7 @@ in
   };
 
   config = mkIf cfg.enable {
-
-    networking.nameservers = lib.mkDefault [ "127.0.0.1" ];
+    networking.nameservers = [ "127.0.0.1" ];
 
     systemd.services.dnscrypt-proxy2 = {
       description = "DNSCrypt-proxy client";
