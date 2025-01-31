From: "shivaraj-bh" <me@shivaraj-bh.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/open-webui: quote `services.open-webui.host` in start script
Date: Fri, 31 Jan 2025 10:40:33 +0000
Message-ID: <378244.patch.4b9de23515fc@nixpkgs.nixlore.dev>
In-Reply-To: <378244@nixpkgs.nixlore.dev>
References: <378244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378244/commits/4b9de23515fc6240c1c0a4fbc42ab2ec0e7978e3
X-GitHub-Login: shivaraj-bh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/open-webui.nix | 2 +-
 nixos/tests/open-webui.nix                 | 1 +
 2 files changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/open-webui.nix b/nixos/modules/services/misc/open-webui.nix
index 37cf05fe012b..89c2f34b6699 100644
--- a/nixos/modules/services/misc/open-webui.nix
+++ b/nixos/modules/services/misc/open-webui.nix
@@ -97,7 +97,7 @@ in
       } // cfg.environment;
 
       serviceConfig = {
-        ExecStart = "${lib.getExe cfg.package} serve --host ${cfg.host} --port ${toString cfg.port}";
+        ExecStart = "${lib.getExe cfg.package} serve --host \"${cfg.host}\" --port ${toString cfg.port}";
         EnvironmentFile = lib.optional (cfg.environmentFile != null) cfg.environmentFile;
         WorkingDirectory = cfg.stateDir;
         StateDirectory = "open-webui";
diff --git a/nixos/tests/open-webui.nix b/nixos/tests/open-webui.nix
index 27f913dbffd5..91cd52843c11 100644
--- a/nixos/tests/open-webui.nix
+++ b/nixos/tests/open-webui.nix
@@ -15,6 +15,7 @@ in
       {
         services.open-webui = {
           enable = true;
+          host = "";
           environment = {
             # Requires network connection
             RAG_EMBEDDING_MODEL = "";
