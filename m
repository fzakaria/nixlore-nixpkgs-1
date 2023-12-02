From: "Fugi" <me@fugi.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/prometheus-sabnzbd-exporter: disable DynamicUser
Date: Sat, 02 Dec 2023 20:48:50 +0000
Message-ID: <271751.patch.3605b708eda4@nixpkgs.nixlore.dev>
In-Reply-To: <271751@nixpkgs.nixlore.dev>
References: <271751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271751/commits/3605b708eda471656114176d162c67db3a65faf9
X-GitHub-Login: fugidev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/monitoring/prometheus/exporters/sabnzbd.nix        | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/monitoring/prometheus/exporters/sabnzbd.nix b/nixos/modules/services/monitoring/prometheus/exporters/sabnzbd.nix
index 411277494013..0c377be87382 100644
--- a/nixos/modules/services/monitoring/prometheus/exporters/sabnzbd.nix
+++ b/nixos/modules/services/monitoring/prometheus/exporters/sabnzbd.nix
@@ -43,5 +43,7 @@ in
         export SABNZBD_APIKEYS="${apiKeys}"
         exec ${lib.getExe pkgs.prometheus-sabnzbd-exporter}
       '';
+
+      serviceConfig.DynamicUser = false;
     };
 }
