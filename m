From: "provokateurin" <kate@provokateurin.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nextcloud: automatically import system certificates
Date: Sat, 10 May 2025 11:56:17 +0000
Message-ID: <405873.patch.720bde377b52@nixpkgs.nixlore.dev>
In-Reply-To: <405873@nixpkgs.nixlore.dev>
References: <405873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405873/commits/720bde377b5287ff08355d7a71ccdca83caacabb
X-GitHub-Login: provokateurin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By default Nextcloud manages its own certificates and ignores the system certificates.
Usually this is fine, but users will get confused why the additional certificates from `security.pki.certificateFiles` are not trusted by Nextcloud.
Calling the import command multiple times will just update the existing bundle file, so any certificates removed from the system certificates will also be removed from Nextcloud.
---
 nixos/modules/services/web-apps/nextcloud.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
index 65845156fc49..8bf100f306ef 100644
--- a/nixos/modules/services/web-apps/nextcloud.nix
+++ b/nixos/modules/services/web-apps/nextcloud.nix
@@ -1205,6 +1205,8 @@ in
 
               ${lib.getExe occ} upgrade
 
+              ${lib.getExe occ} security:certificates:import /etc/ssl/certs/ca-certificates.crt
+
               ${lib.getExe occ} config:system:delete trusted_domains
 
               ${optionalString (cfg.extraAppsEnable && cfg.extraApps != { }) ''
