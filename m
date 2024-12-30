From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 45/49] nixos/services.resolved: fmt
Date: Mon, 30 Dec 2024 15:16:26 +0000
Message-ID: <369420.patch.c262e122f36b@nixpkgs.nixlore.dev>
In-Reply-To: <369420@nixpkgs.nixlore.dev>
References: <369420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369420/commits/c262e122f36b3595e51e3e635c05dcccf65ce286
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/resolved.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/resolved.nix b/nixos/modules/system/boot/resolved.nix
index 8cf3ecc2d897..4dc482f5d3ab 100644
--- a/nixos/modules/system/boot/resolved.nix
+++ b/nixos/modules/system/boot/resolved.nix
@@ -14,7 +14,9 @@ let
     ${lib.optionalString (
       config.networking.nameservers != [ ]
     ) "DNS=${lib.concatStringsSep " " config.networking.nameservers}"}
-    ${lib.optionalString (cfg.fallbackDns != null) "FallbackDNS=${lib.concatStringsSep " " cfg.fallbackDns}"}
+    ${lib.optionalString (
+      cfg.fallbackDns != null
+    ) "FallbackDNS=${lib.concatStringsSep " " cfg.fallbackDns}"}
     ${lib.optionalString (cfg.domains != [ ]) "Domains=${lib.concatStringsSep " " cfg.domains}"}
     LLMNR=${cfg.llmnr}
     DNSSEC=${cfg.dnssec}
