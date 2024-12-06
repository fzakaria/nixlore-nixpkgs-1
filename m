From: "ThinkChaos" <ThinkChaos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/acme: don't reload services more than once per renew
Date: Fri, 06 Dec 2024 03:18:02 +0000
Message-ID: <362296.patch.74a6678f4447@nixpkgs.nixlore.dev>
In-Reply-To: <362296@nixpkgs.nixlore.dev>
References: <362296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362296/commits/74a6678f44479c55d9d91569b91469601febfef5
X-GitHub-Login: ThinkChaos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nginx and Apache HTTPD already ensure they appear only once per cert,
but it doesn't hurt to also dedupe here as it might catch entries added
outside of nixpkgs, and systemd does reload a service as many times as
appears on the command-line.
---
 nixos/modules/security/acme/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/security/acme/default.nix b/nixos/modules/security/acme/default.nix
index 4cdce9eec9cb..71551ab4c2b0 100644
--- a/nixos/modules/security/acme/default.nix
+++ b/nixos/modules/security/acme/default.nix
@@ -381,7 +381,7 @@ let
             rm renewed
             ${data.postRun}
             ${lib.optionalString (data.reloadServices != [])
-                "systemctl --no-block try-reload-or-restart ${lib.escapeShellArgs data.reloadServices}"
+                "systemctl --no-block try-reload-or-restart ${lib.escapeShellArgs (lib.unique data.reloadServices)}"
             }
           fi
         '');
