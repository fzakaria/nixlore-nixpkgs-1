From: "Peter Lehmann" <peter@lehmann.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/parsedmarc: Fix default of smtp.to
Date: Sat, 06 Jan 2024 04:56:42 +0000
Message-ID: <279068.patch.c0014168e31b@nixpkgs.nixlore.dev>
In-Reply-To: <279068@nixpkgs.nixlore.dev>
References: <279068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279068/commits/c0014168e31b4f3416f2ae9e107a2ccbd24d565e
X-GitHub-Login: peterablehmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/monitoring/parsedmarc.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/monitoring/parsedmarc.nix b/nixos/modules/services/monitoring/parsedmarc.nix
index a146e7ab9543..b142a841eb31 100644
--- a/nixos/modules/services/monitoring/parsedmarc.nix
+++ b/nixos/modules/services/monitoring/parsedmarc.nix
@@ -297,7 +297,7 @@ in
 
             to = lib.mkOption {
               type = with lib.types; nullOr (listOf str);
-              default = null;
+              default = [];
               description = lib.mdDoc ''
                 The addresses to send outgoing mail to.
               '';
