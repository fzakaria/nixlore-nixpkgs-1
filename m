From: "MarcFontaine" <MarcFontaine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fix typo in name of postgrest configuration options.
Date: Mon, 26 May 2025 18:45:10 +0000
Message-ID: <411197.patch.0ade2fa24272@nixpkgs.nixlore.dev>
In-Reply-To: <411197@nixpkgs.nixlore.dev>
References: <411197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411197/commits/0ade2fa242722848c7fc5f3b77368a7741af274e
X-GitHub-Login: MarcFontaine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The config-file key is 'server-unix-socket-mode'
not 'service-unix-socket-mode'.
---
 nixos/modules/services/databases/postgrest.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/databases/postgrest.nix b/nixos/modules/services/databases/postgrest.nix
index e9e03089a8b2..5cd90db3609a 100644
--- a/nixos/modules/services/databases/postgrest.nix
+++ b/nixos/modules/services/databases/postgrest.nix
@@ -247,7 +247,7 @@ in
 
     # Since we're using DynamicUser, we can't add the e.g. nginx user to
     # a postgrest group, so the unix socket must be world-readable to make it useful.
-    services.postgrest.settings.service-unix-socket-mode = "666";
+    services.postgrest.settings.server-unix-socket-mode = "666";
 
     systemd.services.postgrest = {
       description = "PostgREST";
