From: "Jordan Williams" <jordan@jwillikers.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/mopidy: restart the systemd service on failure
Date: Tue, 19 Nov 2024 12:34:11 +0000
Message-ID: <357250.patch.90dfafee3599@nixpkgs.nixlore.dev>
In-Reply-To: <357250@nixpkgs.nixlore.dev>
References: <357250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357250/commits/90dfafee359919d2574139ce4da1c896b45e5d4e
X-GitHub-Login: jwillikers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This ensures Mopidy is running, even after crashes.
---
 nixos/modules/services/audio/mopidy.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/audio/mopidy.nix b/nixos/modules/services/audio/mopidy.nix
index 8ed701f9c9e4..235a5a896e05 100644
--- a/nixos/modules/services/audio/mopidy.nix
+++ b/nixos/modules/services/audio/mopidy.nix
@@ -77,6 +77,7 @@ in {
       description = "mopidy music player daemon";
       serviceConfig = {
         ExecStart = "${mopidyEnv}/bin/mopidy --config ${lib.concatStringsSep ":" ([mopidyConf] ++ cfg.extraConfigFiles)}";
+        Restart = "on-failure";
         User = "mopidy";
       };
     };
