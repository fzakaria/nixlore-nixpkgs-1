From: "Charlie Egan" <charlieegan3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/navidrome: Add environmentFile config option
Date: Thu, 13 Mar 2025 10:03:17 +0000
Message-ID: <389471.patch.20c9782e2fc4@nixpkgs.nixlore.dev>
In-Reply-To: <389471@nixpkgs.nixlore.dev>
References: <389471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389471/commits/20c9782e2fc4f0b24b6c1b364eb46cbfe9ebc160
X-GitHub-Login: charlieegan3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is intended to be used to set secret environment variables for
navidrome, such as ListenBrainz/LastFM API keys.

Signed-off-by: Charlie Egan <charlieegan3@users.noreply.github.com>
---
 nixos/modules/services/audio/navidrome.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/nixos/modules/services/audio/navidrome.nix b/nixos/modules/services/audio/navidrome.nix
index 41d3da158bca..c3540196c7a3 100644
--- a/nixos/modules/services/audio/navidrome.nix
+++ b/nixos/modules/services/audio/navidrome.nix
@@ -77,6 +77,12 @@ in
         default = false;
         description = "Whether to open the TCP port in the firewall";
       };
+
+      environmentFile = lib.mkOption {
+        type = lib.types.nullOr lib.types.path;
+        default = null;
+        description = "Environment file, used to set any secret ND_* environment variables.";
+      };
     };
   };
 
@@ -105,6 +111,7 @@ in
             ExecStart = ''
               ${getExe cfg.package} --configfile ${settingsFormat.generate "navidrome.json" cfg.settings}
             '';
+            EnvironmentFile = lib.mkIf (cfg.environmentFile != null) [ cfg.environmentFile ];
             User = cfg.user;
             Group = cfg.group;
             StateDirectory = "navidrome";
