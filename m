From: "Walter Huf" <hufman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/ntpd: Require network-online.target
Date: Mon, 24 Feb 2025 00:21:48 +0000
Message-ID: <384636.patch.f246acb7107e@nixpkgs.nixlore.dev>
In-Reply-To: <384636@nixpkgs.nixlore.dev>
References: <384636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384636/commits/f246acb7107e0202913d43f344bf5ff6191d974c
X-GitHub-Login: hufman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sometimes ntpd fails to start if some of the network interfaces aren't yet ready
---
 nixos/modules/services/networking/ntp/ntpd.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/networking/ntp/ntpd.nix b/nixos/modules/services/networking/ntp/ntpd.nix
index 84f79df52b0e..32174b0c1cdf 100644
--- a/nixos/modules/services/networking/ntp/ntpd.nix
+++ b/nixos/modules/services/networking/ntp/ntpd.nix
@@ -149,6 +149,7 @@ in
     systemd.services.ntpd = {
       description = "NTP Daemon";
 
+      requires = [ "network-online.target" ];
       wantedBy = [ "multi-user.target" ];
       wants = [ "time-sync.target" ];
       before = [ "time-sync.target" ];
