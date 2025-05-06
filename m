From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/postgrest: make unix-socket accessible for other services
Date: Tue, 06 May 2025 09:18:19 +0000
Message-ID: <404596.patch.0f9a499fbc60@nixpkgs.nixlore.dev>
In-Reply-To: <404596@nixpkgs.nixlore.dev>
References: <404596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404596/commits/0f9a499fbc60edfbadde25130b05c57374be3308
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/databases/postgrest.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/modules/services/databases/postgrest.nix b/nixos/modules/services/databases/postgrest.nix
index 34d36bae0bee..e9e03089a8b2 100644
--- a/nixos/modules/services/databases/postgrest.nix
+++ b/nixos/modules/services/databases/postgrest.nix
@@ -245,6 +245,10 @@ in
       lib.optional (cfg.settings.admin-server-port != null && cfg.settings.server-host != "127.0.0.1")
         "The PostgREST admin server is potentially listening on a public host. This may expose sensitive information via the `/config` endpoint.";
 
+    # Since we're using DynamicUser, we can't add the e.g. nginx user to
+    # a postgrest group, so the unix socket must be world-readable to make it useful.
+    services.postgrest.settings.service-unix-socket-mode = "666";
+
     systemd.services.postgrest = {
       description = "PostgREST";
 
