From: "Ratchanan Srirattanamet" <peathot@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/kimai: fix an error on first init after an upgrade
Date: Tue, 07 Jan 2025 21:12:32 +0000
Message-ID: <371917.patch.be185a3fae48@nixpkgs.nixlore.dev>
In-Reply-To: <371917@nixpkgs.nixlore.dev>
References: <371917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371917/commits/be185a3fae48b8201ca1ab790678358dbde23217
X-GitHub-Login: peat-psuwit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Prevent 'kimai:install' console command from both clearing and warming
cache in one go. Instead, run 'cache:clear' and 'cache:warmup'
separately. This seems fix the following error which appears on the
first init after an upgrade:

Fatal error: Cannot declare class App\Entity\Timesheet, because the name
is already in use in /nix/store/<...>/share/php/kimai/src/Entity/
Timesheet.php on line 50
23:42:49 CRITICAL  [php] Fatal Compile Error: Cannot declare class
App\Entity\Timesheet, because the name is already in use ["exception"
=> Symfony\Component\ErrorHandler\Error\FatalError { …}] ["channel" =>
"php"]
In Timesheet.php line 50:
  Compile Error: Cannot declare class App\Entity\Timesheet, because the
  name is already in use
kimai:install [--no-cache]
---
 nixos/modules/services/web-apps/kimai.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/kimai.nix b/nixos/modules/services/web-apps/kimai.nix
index 91735b282fcc..191b703e5d84 100644
--- a/nixos/modules/services/web-apps/kimai.nix
+++ b/nixos/modules/services/web-apps/kimai.nix
@@ -322,7 +322,11 @@ in
 
                 # Run kimai:install to ensure database is created or updated.
                 # Note that kimai:update is an alias to kimai:install.
-                ${pkg hostName cfg}/bin/console kimai:install
+                ${pkg hostName cfg}/bin/console kimai:install --no-cache
+                # Clear cache and warmup cache separately, to avoid "Cannot declare
+                # class App\Entity\Timesheet" error on first init after upgrade.
+                ${pkg hostName cfg}/bin/console cache:clear --env=prod
+                ${pkg hostName cfg}/bin/console cache:warmup --env=prod
               '';
 
             serviceConfig = {
