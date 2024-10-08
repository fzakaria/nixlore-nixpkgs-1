From: "Bob Bobber" <user@example.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/onlyoffice: add allowLocalConnections option
Date: Tue, 08 Oct 2024 02:09:23 +0000
Message-ID: <347209.patch.cd8540da5589@nixpkgs.nixlore.dev>
In-Reply-To: <347209@nixpkgs.nixlore.dev>
References: <347209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347209/commits/cd8540da55892dd6f6e3d795de759daee82cbb8c
X-GitHub-Login: bobberb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Allow the document server to download files from private and
link-local IP addresses by setting `allowPrivateIPAddress` and
`allowMetaIPAddress` to true in the request-filtering-agent
configuration.

Resolves https://github.com/NixOS/nixpkgs/issues/317225
---
 nixos/modules/services/web-apps/onlyoffice.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/nixos/modules/services/web-apps/onlyoffice.nix b/nixos/modules/services/web-apps/onlyoffice.nix
index 526ef9269645..7649f2132eeb 100644
--- a/nixos/modules/services/web-apps/onlyoffice.nix
+++ b/nixos/modules/services/web-apps/onlyoffice.nix
@@ -58,6 +58,12 @@ in
       description = "Port the OnlyOffice document server should listen on.";
     };
 
+    allowLocalConnections = lib.mkOption {
+      type = lib.types.bool;
+      default = false;
+      description = "Whether to allow the document server to download files from private IP addresses.";
+    };
+
     examplePort = lib.mkOption {
       type = lib.types.port;
       default = null;
@@ -308,6 +314,10 @@ in
             # https://github.com/ONLYOFFICE/Docker-DocumentServer/blob/master/run-document-server.sh
             FS_SECRET_STRING=$(cut -d '"' -f 2 < ${cfg.securityNonceFile})
             jq '
+            ${lib.optionalString cfg.allowLocalConnections ''
+              .services.CoAuthoring."request-filtering-agent".allowPrivateIPAddress = true |
+              .services.CoAuthoring."request-filtering-agent".allowMetaIPAddress = true |
+            ''}
               .storage.fs.secretString = "'$FS_SECRET_STRING'" |
               .services.CoAuthoring.server.port = ${toString cfg.port} |
               .services.CoAuthoring.sql.dbHost = "${cfg.postgresHost}" |
