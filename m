From: "ActuallyRuben" <ruben@actuallyruben.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/mongodb: fix initialScript when no initialRootPasswordFile is set
Date: Fri, 20 Jun 2025 12:09:26 +0000
Message-ID: <418421.patch.d643bc40c3f0@nixpkgs.nixlore.dev>
In-Reply-To: <418421@nixpkgs.nixlore.dev>
References: <418421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418421/commits/d643bc40c3f0ace75f7abb65c5210695b58c55bc
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3400dbdfcd2320dfc33b149f764bf079e8d229e7)
---
 nixos/modules/services/databases/mongodb.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/databases/mongodb.nix b/nixos/modules/services/databases/mongodb.nix
index 129b679d73f8..1eba6fdc60af 100644
--- a/nixos/modules/services/databases/mongodb.nix
+++ b/nixos/modules/services/databases/mongodb.nix
@@ -199,7 +199,7 @@ in
       postStart = ''
         if test -e "${cfg.dbpath}/.first_startup"; then
           ${lib.optionalString (cfg.initialScript != null) ''
-            initialRootPassword=$(<${cfg.initialRootPasswordFile})
+            ${lib.optionalString (cfg.enableAuth) "initialRootPassword=$(<${cfg.initialRootPasswordFile})"}
             ${mongoshExe} ${lib.optionalString (cfg.enableAuth) "-u root -p $initialRootPassword"} admin "${cfg.initialScript}"
           ''}
           rm -f "${cfg.dbpath}/.first_startup"
