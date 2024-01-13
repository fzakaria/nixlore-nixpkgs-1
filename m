From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] readstat: fix `gcc-13` build failure
Date: Sat, 13 Jan 2024 17:12:15 +0000
Message-ID: <280754.r1820066211@nixpkgs.nixlore.dev>
In-Reply-To: <280754@nixpkgs.nixlore.dev>
References: <280754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280754#pullrequestreview-1820066211
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this is a legit warning and should be fixed.
```diff
diff --git a/src/bin/readstat.c b/src/bin/readstat.c
index aab6c9a..4fad6d3 100644
--- a/src/bin/readstat.c
+++ b/src/bin/readstat.c
@@ -397,19 +397,19 @@ cleanup:
         module->finish(rs_ctx->module_ctx);
     }
 
-    free(rs_ctx);
+    int result = error != READSTAT_OK;
 
-    if (error != READSTAT_OK) {
+    if (result) {
         if (file_exists) {
             fprintf(stderr, "Error opening %s: File exists (Use -f to overwrite)\n", output_filename);
         } else {
             fprintf(stderr, "Error processing %s: %s\n", rs_ctx->error_filename, readstat_error_message(error));
             unlink(output_filename);
         }
-        return 1;
     }
 
-    return 0;
+    free(rs_ctx);
+    return result;
 }
 
 size_t readstat_strftime(char *s, size_t maxsize, const char *format, time_t timestamp) {
```
