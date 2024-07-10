From: "Artur Faizullin" <artur.faizullin@aimms.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/opentelemetry-collector: Use SupplementaryGroups to add the dynamic user to systemd-journal group OpenTelemetry collector's Journald Receiver has not enough permissions
Date: Wed, 10 Jul 2024 09:17:33 +0000
Message-ID: <326068.patch.40013729d39a@nixpkgs.nixlore.dev>
In-Reply-To: <326068@nixpkgs.nixlore.dev>
References: <326068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326068/commits/40013729d39a2618a06c86bfb6c8843468367cfb
X-GitHub-Login: phozzy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/monitoring/opentelemetry-collector.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/modules/services/monitoring/opentelemetry-collector.nix b/nixos/modules/services/monitoring/opentelemetry-collector.nix
index 4a10a9f9361b..695fe3ef27ec 100644
--- a/nixos/modules/services/monitoring/opentelemetry-collector.nix
+++ b/nixos/modules/services/monitoring/opentelemetry-collector.nix
@@ -65,6 +65,10 @@ in
           NoNewPrivileges = true;
           WorkingDirectory = "/var/lib/opentelemetry-collector";
           StateDirectory = "opentelemetry-collector";
+          SupplementaryGroups = [
+            # allow to read the systemd journal for opentelemetry-collector
+            "systemd-journal"
+          ];
         };
     };
   };
