From: "Sophie Taylor" <sophie@spacekitteh.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/opentelemetry-collector: use systemd service script option
Date: Fri, 04 Apr 2025 04:25:56 +0000
Message-ID: <395925.patch.f25993b981bb@nixpkgs.nixlore.dev>
In-Reply-To: <395925@nixpkgs.nixlore.dev>
References: <395925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395925/commits/f25993b981bb88b04f1e71bb870d9944f5c4f1c9
X-GitHub-Login: spacekitteh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/monitoring/opentelemetry-collector.nix        | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/monitoring/opentelemetry-collector.nix b/nixos/modules/services/monitoring/opentelemetry-collector.nix
index 125dec00b6cf..e39b08056d71 100644
--- a/nixos/modules/services/monitoring/opentelemetry-collector.nix
+++ b/nixos/modules/services/monitoring/opentelemetry-collector.nix
@@ -60,8 +60,7 @@ in
     systemd.services.opentelemetry-collector = {
       description = "Opentelemetry Collector Service Daemon";
       wantedBy = [ "multi-user.target" ];
-
-      serviceConfig =
+      script =
         let
           conf =
             if cfg.configFile == null then
@@ -69,8 +68,10 @@ in
             else
               cfg.configFile;
         in
+          "${getExe opentelemetry-collector} --config=file:${conf}";
+
+      serviceConfig =
         {
-          ExecStart = "${getExe opentelemetry-collector} --config=file:${conf}";
           DynamicUser = true;
           Restart = "always";
           ProtectSystem = "full";
