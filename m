From: "Chris Moultrie" <821688+tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] paperless: paperless-scheduler PrivateNetwork=false
Date: Fri, 17 Jan 2025 22:40:37 +0000
Message-ID: <374662.patch.6cafed9cf23a@nixpkgs.nixlore.dev>
In-Reply-To: <374662@nixpkgs.nixlore.dev>
References: <374662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374662/commits/6cafed9cf23ac77a8a04179527c197cb09742f86
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

paperless-scheduler must reach out to redis, PrivateNetwork only grants
loopback access and no network access.
---
 nixos/modules/services/misc/paperless.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/misc/paperless.nix b/nixos/modules/services/misc/paperless.nix
index 9ffb233bd71c..cc251dafa450 100644
--- a/nixos/modules/services/misc/paperless.nix
+++ b/nixos/modules/services/misc/paperless.nix
@@ -331,6 +331,8 @@ in
         ExecStart = "${cfg.package}/bin/celery --app paperless beat --loglevel INFO";
         Restart = "on-failure";
         LoadCredential = lib.optionalString (cfg.passwordFile != null) "PAPERLESS_ADMIN_PASSWORD:${cfg.passwordFile}";
+        # Needs to talk to redis server for scheduling
+        PrivateNetwork = false;
       };
       environment = env;
 
