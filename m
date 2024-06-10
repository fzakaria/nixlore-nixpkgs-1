From: "Andres Gongora" <mail@andresgongora.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/ddclient: create RunTime directory during install
Date: Mon, 10 Jun 2024 18:09:02 +0000
Message-ID: <318869.patch.60f53050aac1@nixpkgs.nixlore.dev>
In-Reply-To: <318869@nixpkgs.nixlore.dev>
References: <318869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318869/commits/60f53050aac17d51fa66d3a08c3e6a64bfc9b223
X-GitHub-Login: andresgongora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Append `-D` to `install` to create leading path to files. This solves issues on instances where the configuration file can not be emplaced under `/run/ddclient/ddclient.conf` because the directory `/run/ddclient/` does not exist.

I'm unsure if the aforementioned directory should have been created or not, but this at least solves the issue on my machine. Maybe this would hide away a more serious problem.
---
 nixos/modules/services/networking/ddclient.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/networking/ddclient.nix b/nixos/modules/services/networking/ddclient.nix
index 272a50eb92de..97de8606ed34 100644
--- a/nixos/modules/services/networking/ddclient.nix
+++ b/nixos/modules/services/networking/ddclient.nix
@@ -30,9 +30,9 @@ let
   configFile = if (cfg.configFile != null) then cfg.configFile else configFile';
 
   preStart = ''
-    install --mode=600 --owner=$USER ${configFile} /run/${RuntimeDirectory}/ddclient.conf
+    install -D --mode=600 --owner=$USER ${configFile} /run/${RuntimeDirectory}/ddclient.conf
     ${lib.optionalString (cfg.configFile == null) (if (cfg.protocol == "nsupdate") then ''
-      install --mode=600 --owner=$USER ${cfg.passwordFile} /run/${RuntimeDirectory}/ddclient.key
+      install -D --mode=600 --owner=$USER ${cfg.passwordFile} /run/${RuntimeDirectory}/ddclient.key
     '' else if (cfg.passwordFile != null) then ''
       "${pkgs.replace-secret}/bin/replace-secret" "@password_placeholder@" "${cfg.passwordFile}" "/run/${RuntimeDirectory}/ddclient.conf"
     '' else ''
