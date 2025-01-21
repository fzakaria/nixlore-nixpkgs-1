From: "oxalica" <oxalicc@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/earlyoom: disable DynamicUser with notifications enabled
Date: Tue, 21 Jan 2025 22:06:00 +0000
Message-ID: <375649.patch.e56bb1aeebad@nixpkgs.nixlore.dev>
In-Reply-To: <375649@nixpkgs.nixlore.dev>
References: <375649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375649/commits/e56bb1aeebad1e2429dd62925976c4bf16531a5d
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise D-Bus access will be blocked due to upstream issues.

- https://github.com/rfjakob/earlyoom/issues/270
- https://github.com/systemd/systemd/issues/22737
---
 nixos/modules/services/system/earlyoom.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/nixos/modules/services/system/earlyoom.nix b/nixos/modules/services/system/earlyoom.nix
index 532c8c75076f..9fd490486a3c 100644
--- a/nixos/modules/services/system/earlyoom.nix
+++ b/nixos/modules/services/system/earlyoom.nix
@@ -178,6 +178,11 @@ in
       # from /etc/default/earlyoom.
       serviceConfig.EnvironmentFile = "";
 
+      # Workaround: Upstream DynamicUser=true prevents notifications being sent to D-Bus.
+      # - earlyoom: https://github.com/NixOS/nixpkgs/issues/374959
+      # - systemd: https://github.com/systemd/systemd/issues/22737
+      serviceConfig.DynamicUser = mkDefault (!cfg.enableNotifications);
+
       environment.EARLYOOM_ARGS =
         lib.cli.toGNUCommandLineShell { } {
           m =
