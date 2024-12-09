From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] nixos/home-assistant: add reference to signal handling section
Date: Mon, 09 Dec 2024 18:02:13 +0000
Message-ID: <363666.patch.ee59cca0f104@nixpkgs.nixlore.dev>
In-Reply-To: <363666@nixpkgs.nixlore.dev>
References: <363666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363666/commits/ee59cca0f10442ec9fdc5fb7b1cec0fdf4b5cfb6
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/home-automation/home-assistant.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/modules/services/home-automation/home-assistant.nix b/nixos/modules/services/home-automation/home-assistant.nix
index 2b9113eabdc5..599d33724ad3 100644
--- a/nixos/modules/services/home-automation/home-assistant.nix
+++ b/nixos/modules/services/home-automation/home-assistant.nix
@@ -720,6 +720,9 @@ in {
         Group = "hass";
         WorkingDirectory = cfg.configDir;
         Restart = "on-failure";
+
+        # Signal handling
+        # homeassistant/helpers/signal.py
         RestartForceExitStatus = "100";
         SuccessExitStatus = "100";
         KillSignal = "SIGINT";
