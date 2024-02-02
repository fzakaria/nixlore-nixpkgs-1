From: "talyz" <kim.lindberger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/parsedmarc: Fix apply for smtp.to
Date: Fri, 02 Feb 2024 16:58:55 +0000
Message-ID: <285840.patch.cac2a81e4a1c@nixpkgs.nixlore.dev>
In-Reply-To: <285840@nixpkgs.nixlore.dev>
References: <285840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285840/commits/cac2a81e4a1ca5b041b64a1845172a7cc9af9068
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An incomplete implementation which left out null values was added in
https://github.com/NixOS/nixpkgs/pull/246992. Complete it by adding
the missing check.
---
 nixos/modules/services/monitoring/parsedmarc.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/monitoring/parsedmarc.nix b/nixos/modules/services/monitoring/parsedmarc.nix
index cddda7e639bd..f9457f04243f 100644
--- a/nixos/modules/services/monitoring/parsedmarc.nix
+++ b/nixos/modules/services/monitoring/parsedmarc.nix
@@ -305,7 +305,7 @@ in
               description = lib.mdDoc ''
                 The addresses to send outgoing mail to.
               '';
-              apply = x: if x == [] then null else lib.concatStringsSep "," x;
+              apply = x: if elem x [ [] null ] then null else lib.concatStringsSep "," x;
             };
           };
 
