From: =?utf-8?q?Rados=C5=82aw_=C5=9Anie=C5=BCek?= <snieguzary@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update nixos/modules/services/security/usbguard.nix
Date: Tue, 30 Jan 2024 10:29:09 +0000
Message-ID: <284979.patch.1cd9f2b4fc79@nixpkgs.nixlore.dev>
In-Reply-To: <284979@nixpkgs.nixlore.dev>
References: <284979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284979/commits/1cd9f2b4fc795497b54f08c0173bb34167041170
X-GitHub-Login: rsniezek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Applied suggestion from Qyriad

Co-authored-by: Qyriad <qyriad@gmail.com>
---
 nixos/modules/services/security/usbguard.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/security/usbguard.nix b/nixos/modules/services/security/usbguard.nix
index 1c4ec3a2e9d1..982b028afac5 100644
--- a/nixos/modules/services/security/usbguard.nix
+++ b/nixos/modules/services/security/usbguard.nix
@@ -174,7 +174,7 @@ in
 
   config = mkIf cfg.enable {
 
-    environment.systemPackages = if cfg.notifierEnable then [ cfg.package pkgs.usbguard-notifier ] else [ cfg.package ];
+    environment.systemPackages = [ cfg.package ] ++ lib.optionals cfg.notifierEnable [ pkgs.usbguard-notifier ];
 
     systemd.services = {
       usbguard = {
