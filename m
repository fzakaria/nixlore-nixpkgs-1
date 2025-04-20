From: "melvyn2" <melvyn2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] seafile-server: 11.0.12 -> 12.0.7
Date: Sun, 20 Apr 2025 17:58:43 +0000
Message-ID: <369550.c2817275296@nixpkgs.nixlore.dev>
In-Reply-To: <369550@nixpkgs.nixlore.dev>
References: <369550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369550#issuecomment-2817275296
X-GitHub-Login: melvyn2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Drafted pending PR: https://github.com/haiwen/seafile-server/pull/753
For now I'm using this patch applied to seafile-server:
```diff
diff --git a/server/seafile-session.c b/server/seafile-session.c
index 7cc59fb..06f0821 100644
--- a/server/seafile-session.c
+++ b/server/seafile-session.c
@@ -116,6 +116,8 @@ load_config (SeafileSession *session, const char *config_file_path)
     const char *private_key = NULL;
     const char *site_root = NULL;
     const char *log_to_stdout = NULL;
+    const char *seahub_host = NULL;
+    const char *seahub_proto = NULL;
 
     config = g_key_file_new ();
     if (!g_key_file_load_from_file (config, config_file_path,
@@ -148,6 +150,8 @@ load_config (SeafileSession *session, const char *config_file_path)
     private_key = g_getenv("JWT_PRIVATE_KEY");
     site_root = g_getenv("SITE_ROOT");
     log_to_stdout = g_getenv("SEAFILE_LOG_TO_STDOUT");
+    seahub_host = g_getenv("SEAFILE_SERVER_HOSTNAME");
+    seahub_proto = g_getenv("SEAFILE_SERVER_PROTOCOL");
 
     if (!private_key) {
         seaf_warning ("Failed to read JWT_PRIVATE_KEY.\n");
@@ -164,7 +168,7 @@ load_config (SeafileSession *session, const char *config_file_path)
     if (!site_root || g_strcmp0 (site_root, "") == 0) {
         site_root = "/";
     }
-    session->seahub_url = g_strdup_printf("http://127.0.0.1:8000%sapi/v2.1/internal", site_root);
+    session->seahub_url = g_strdup_printf("%s://%s%sapi/v2.1/internal", seahub_proto, seahub_host, site_root);
     session->seahub_conn_pool = connection_pool_new ();
 
     if (g_strcmp0 (log_to_stdout, "true") == 0) {

```
