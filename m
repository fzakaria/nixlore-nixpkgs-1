From: "Ryan Horiguchi" <ryan.horiguchi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/bind: only listen on ipv6 if enabled
Date: Sat, 24 May 2025 12:45:37 +0000
Message-ID: <410501.patch.2b42b97557ec@nixpkgs.nixlore.dev>
In-Reply-To: <410501@nixpkgs.nixlore.dev>
References: <410501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410501/commits/2b42b97557ecec6a51f0bbd230c4f24f91353f0c
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/bind.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/networking/bind.nix b/nixos/modules/services/networking/bind.nix
index 28b4a1b306bb..1fc0596c7357 100644
--- a/nixos/modules/services/networking/bind.nix
+++ b/nixos/modules/services/networking/bind.nix
@@ -111,9 +111,9 @@ let
         listen-on port ${toString cfg.listenOnPort} { ${
           lib.concatMapStrings (entry: " ${entry}; ") cfg.listenOn
         } };
-        listen-on-v6 port ${toString cfg.listenOnIpv6Port} { ${
+        ${lib.optionalString config.networking.enableIPv6 "listen-on-v6 port ${toString cfg.listenOnIpv6Port} { ${
           lib.concatMapStrings (entry: " ${entry}; ") cfg.listenOnIpv6
-        } };
+        } };"}
         allow-query-cache { cachenetworks; };
         blackhole { badnetworks; };
         forward ${cfg.forward};
