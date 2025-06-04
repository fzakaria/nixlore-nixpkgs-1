From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/pretix: do not escape celery args
Date: Wed, 04 Jun 2025 21:02:39 +0000
Message-ID: <414052.patch.6914687f8d54@nixpkgs.nixlore.dev>
In-Reply-To: <414052@nixpkgs.nixlore.dev>
References: <414052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414052/commits/6914687f8d547fb30de2cb87961ae6e38fcb02c0
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise it fails with:

May 28 20:39:49 pretix systemd[1]: Started pretix asynchronous job runner.
May 28 20:39:50 pretix celery[958]: Usage: celery worker [OPTIONS]
May 28 20:39:50 pretix celery[958]: Try 'celery worker --help' for help.
May 28 20:39:50 pretix celery[958]: Error: No such option: -–
May 28 20:39:50 pretix systemd[1]: pretix-worker.service: Main process exited, code=exited, status=2/INVALIDARGUMENT
---
 nixos/modules/services/web-apps/pretix.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/pretix.nix b/nixos/modules/services/web-apps/pretix.nix
index 75c95464d6fa..48e4c36fa45b 100644
--- a/nixos/modules/services/web-apps/pretix.nix
+++ b/nixos/modules/services/web-apps/pretix.nix
@@ -140,7 +140,7 @@ in
 
           See <https://docs.celeryq.dev/en/stable/reference/cli.html#celery-worker> for more info.
         '';
-        apply = utils.escapeSystemdExecArgs;
+        apply = lib.concatStringsSep " ";
       };
     };
 
