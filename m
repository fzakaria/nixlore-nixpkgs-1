From: "e1mo" <git@e1mo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/pretix: raise TimeoutStartSec
Date: Thu, 21 Mar 2024 14:52:39 +0000
Message-ID: <297737.patch.bc25c4bd7d2d@nixpkgs.nixlore.dev>
In-Reply-To: <297737@nixpkgs.nixlore.dev>
References: <297737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297737/commits/bc25c4bd7d2d2b437a36e0f884787fd5e29245fd
X-GitHub-Login: e1mo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On some slower systems or ones with a slower database (connection) the
initial migrations can exceed the default 90s timeout.
---
 nixos/modules/services/web-apps/pretix.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/web-apps/pretix.nix b/nixos/modules/services/web-apps/pretix.nix
index 18d4a20beeec..2355f8c450a1 100644
--- a/nixos/modules/services/web-apps/pretix.nix
+++ b/nixos/modules/services/web-apps/pretix.nix
@@ -535,6 +535,7 @@ in
           fi
         '';
         serviceConfig = {
+          TimeoutStartSec = "5min";
           ExecStart = "${getExe' pythonEnv "gunicorn"} --bind unix:/run/pretix/pretix.sock ${cfg.gunicorn.extraArgs} pretix.wsgi";
           RuntimeDirectory = "pretix";
         };
