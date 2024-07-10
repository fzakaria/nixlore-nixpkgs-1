From: "Artur Faizullin" <artur.faizullin@aimms.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/opentelemetry-collector: Avoid using a fixed hardcoded path Follow the boyscout rule.
Date: Wed, 10 Jul 2024 09:17:34 +0000
Message-ID: <326068.patch.4e3c5fb7137f@nixpkgs.nixlore.dev>
In-Reply-To: <326068@nixpkgs.nixlore.dev>
References: <326068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326068/commits/4e3c5fb7137f34623598667c8a80bae2d8d66169
X-GitHub-Login: phozzy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/monitoring/opentelemetry-collector.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/monitoring/opentelemetry-collector.nix b/nixos/modules/services/monitoring/opentelemetry-collector.nix
index 695fe3ef27ec..d9b8c27ccdfe 100644
--- a/nixos/modules/services/monitoring/opentelemetry-collector.nix
+++ b/nixos/modules/services/monitoring/opentelemetry-collector.nix
@@ -63,7 +63,7 @@ in
           ProtectSystem = "full";
           DevicePolicy = "closed";
           NoNewPrivileges = true;
-          WorkingDirectory = "/var/lib/opentelemetry-collector";
+          WorkingDirectory = "%S/opentelemetry-collector";
           StateDirectory = "opentelemetry-collector";
           SupplementaryGroups = [
             # allow to read the systemd journal for opentelemetry-collector
