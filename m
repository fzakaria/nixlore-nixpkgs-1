From: "Elijah M. Immer" <me@eimmer.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] scrutiny.collector: fix endpoint to include basepath
Date: Sun, 29 Dec 2024 20:06:09 +0000
Message-ID: <369221.patch.c1f2face8f06@nixpkgs.nixlore.dev>
In-Reply-To: <369221@nixpkgs.nixlore.dev>
References: <369221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369221/commits/c1f2face8f069559028864007a2e378812612d19
X-GitHub-Login: elijahimmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When the base path is specified, yet not added to the endpoint scrutiny
will not be able to collect any data, and will thus not work properly.
---
 nixos/modules/services/monitoring/scrutiny.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/monitoring/scrutiny.nix b/nixos/modules/services/monitoring/scrutiny.nix
index 37a991674dae..f496c61ee96a 100644
--- a/nixos/modules/services/monitoring/scrutiny.nix
+++ b/nixos/modules/services/monitoring/scrutiny.nix
@@ -143,8 +143,8 @@ in
 
             options.api.endpoint = mkOption {
               type = str;
-              default = "http://${cfg.settings.web.listen.host}:${toString cfg.settings.web.listen.port}";
-              defaultText = literalExpression ''"http://''${config.services.scrutiny.settings.web.listen.host}:''${config.services.scrutiny.settings.web.listen.port}"'';
+              default = "http://${cfg.settings.web.listen.host}:${toString cfg.settings.web.listen.port}${cfg.settings.web.listen.basepath}";
+              defaultText = literalExpression ''"http://''${config.services.scrutiny.settings.web.listen.host}:''${config.services.scrutiny.settings.web.listen.port}''${config.services.scrutiny.settings.web.listen.basepath}"'';
               description = "Scrutiny app API endpoint for sending metrics to.";
             };
 
