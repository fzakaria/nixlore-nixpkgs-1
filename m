From: "ppom" <ppom@ppom.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 038/100] nixos/slskd: remove useless inotify watches
Date: Thu, 20 Mar 2025 00:07:21 +0000
Message-ID: <391408.patch.2963d1837894@nixpkgs.nixlore.dev>
In-Reply-To: <391408@nixpkgs.nixlore.dev>
References: <391408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391408/commits/2963d18378949264695e398e115fa575990c4a87
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closes #389397

(cherry picked from commit 5611f102a27b578352a27888330aa4a2a2ef9050)
---
 nixos/modules/services/web-apps/slskd.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/web-apps/slskd.nix b/nixos/modules/services/web-apps/slskd.nix
index 7d4bc66c7399..cea0a2b03edf 100644
--- a/nixos/modules/services/web-apps/slskd.nix
+++ b/nixos/modules/services/web-apps/slskd.nix
@@ -282,6 +282,7 @@ in {
         Type = "simple";
         User = cfg.user;
         Group = cfg.group;
+        Environment = ["DOTNET_USE_POLLING_FILE_WATCHER=1"];
         EnvironmentFile = lib.mkIf (cfg.environmentFile != null) cfg.environmentFile;
         StateDirectory = "slskd";  # Creates /var/lib/slskd and manages permissions
         ExecStart = "${cfg.package}/bin/slskd --app-dir /var/lib/slskd --config ${configurationYaml}";
