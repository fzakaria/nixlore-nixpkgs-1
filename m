From: "Carsten Rodin" <19612711+carstoid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] add writable option
Date: Sun, 19 Nov 2023 14:09:16 +0000
Message-ID: <268504.patch.192b2c317326@nixpkgs.nixlore.dev>
In-Reply-To: <268504@nixpkgs.nixlore.dev>
References: <268504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268504/commits/192b2c317326251a1772ca048a5f975750d6e68f
X-GitHub-Login: carstoid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

addresses breaking change in ttyd 1.7.4, where the web terminal is now readonly by default, by providing a new option "writable"
---
 nixos/modules/services/web-servers/ttyd.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/nixos/modules/services/web-servers/ttyd.nix b/nixos/modules/services/web-servers/ttyd.nix
index 3b1d87ccb483..17554ba1d4aa 100644
--- a/nixos/modules/services/web-servers/ttyd.nix
+++ b/nixos/modules/services/web-servers/ttyd.nix
@@ -14,6 +14,7 @@ let
          ++ (concatLists (mapAttrsToList (_k: _v: [ "--client-option" "${_k}=${_v}" ]) cfg.clientOptions))
          ++ [ "--terminal-type" cfg.terminalType ]
          ++ optionals cfg.checkOrigin [ "--check-origin" ]
+         ++ optionals cfg.writable [ "--writable" ]
          ++ [ "--max-clients" (toString cfg.maxClients) ]
          ++ optionals (cfg.indexFile != null) [ "--index" cfg.indexFile ]
          ++ optionals cfg.enableIPv6 [ "--ipv6" ]
@@ -75,6 +76,12 @@ in
         description = lib.mdDoc "Signal to send to the command on session close.";
       };
 
+      writable = mkOption {
+        type = types.bool;
+        default = false;
+        description = lib.mdDoc "Allow clients to write to the TTY.";
+      };
+
       clientOptions = mkOption {
         type = types.attrsOf types.str;
         default = {};
