From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] curlMinimal: backport patch for CVE-2025-5399
Date: Wed, 04 Jun 2025 15:48:50 +0000
Message-ID: <413957.patch.db6ec0f71713@nixpkgs.nixlore.dev>
In-Reply-To: <413957@nixpkgs.nixlore.dev>
References: <413957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413957/commits/db6ec0f71713a8bbc21edb151b0fe95191681995
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 .../cu/curlMinimal/fix-CVE-2025-5399.patch    | 25 +++++++++++++++
 pkgs/by-name/cu/curlMinimal/package.nix       | 32 +++++++++++--------
 2 files changed, 43 insertions(+), 14 deletions(-)
 create mode 100644 pkgs/by-name/cu/curlMinimal/fix-CVE-2025-5399.patch

diff --git a/pkgs/by-name/cu/curlMinimal/fix-CVE-2025-5399.patch b/pkgs/by-name/cu/curlMinimal/fix-CVE-2025-5399.patch
new file mode 100644
index 000000000000..f599a4422b51
--- /dev/null
+++ b/pkgs/by-name/cu/curlMinimal/fix-CVE-2025-5399.patch
@@ -0,0 +1,25 @@
+From d1145df24de8f80e6b167fbc4f28b86bcd0c6832 Mon Sep 17 00:00:00 2001
+From: z2_ <88509734+z2-2z@users.noreply.github.com>
+Date: Sat, 31 May 2025 14:22:00 +0200
+Subject: [PATCH] ws: handle blocked sends better
+
+Closes #17496
+---
+ lib/ws.c | 4 ++++
+ 1 file changed, 4 insertions(+)
+
+diff --git a/lib/ws.c b/lib/ws.c
+index 93ec3a785ad9..61ab5019fd81 100644
+--- a/lib/ws.c
++++ b/lib/ws.c
+@@ -1384,6 +1384,10 @@ CURL_EXTERN CURLcode curl_ws_send(CURL *d, const void *buffer_arg,
+       if(n < 0 && (result != CURLE_AGAIN))
+         goto out;
+       ws->sendbuf_payload += Curl_bufq_len(&ws->sendbuf) - prev_len;
++      if(!ws->sendbuf_payload) {
++        result = CURLE_AGAIN;
++        goto out;
++      }
+     }
+ 
+     /* flush, blocking when in callback */
diff --git a/pkgs/by-name/cu/curlMinimal/package.nix b/pkgs/by-name/cu/curlMinimal/package.nix
index cbedaf5d9c48..bdf42bcbe5ce 100644
--- a/pkgs/by-name/cu/curlMinimal/package.nix
+++ b/pkgs/by-name/cu/curlMinimal/package.nix
@@ -98,22 +98,26 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-A0Hx7ZeibIEauuvTfWK4M5VnkrdgfqPxXQAWE8dt4gI=";
   };
 
-  patches = lib.optionals wolfsslSupport [
-    (fetchpatch {
-      # https://curl.se/docs/CVE-2025-4947.html backported to 8.13. Remove when version is bumped to 8.14.
-      # Note that this works since fetchpatch uses curl, but does not use WolfSSL.
-      name = "curl-CVE-2025-4947.patch";
-      url = "https://github.com/curl/curl/commit/a85f1df4803bbd272905c9e7125.diff";
-      hash = "sha256-zxwcboJwHjpcVciJXoCiSLrkAi0V9GtSEBf14V6cfvQ=";
+  patches =
+    [
+      ./fix-CVE-2025-5399.patch
+    ]
+    ++ lib.optionals wolfsslSupport [
+      (fetchpatch {
+        # https://curl.se/docs/CVE-2025-4947.html backported to 8.13. Remove when version is bumped to 8.14.
+        # Note that this works since fetchpatch uses curl, but does not use WolfSSL.
+        name = "curl-CVE-2025-4947.patch";
+        url = "https://github.com/curl/curl/commit/a85f1df4803bbd272905c9e7125.diff";
+        hash = "sha256-zxwcboJwHjpcVciJXoCiSLrkAi0V9GtSEBf14V6cfvQ=";
 
-      # All the test patches fail to apply (seemingly, they were added for 8.14)
-      includes = [ "lib/vquic/vquic-tls.c" ];
+        # All the test patches fail to apply (seemingly, they were added for 8.14)
+        includes = [ "lib/vquic/vquic-tls.c" ];
 
-      postFetch = ''
-        substituteInPlace $out --replace-fail "ctx->wssl.ssl" "ctx->wssl.handle"
-      '';
-    })
-  ];
+        postFetch = ''
+          substituteInPlace $out --replace-fail "ctx->wssl.ssl" "ctx->wssl.handle"
+        '';
+      })
+    ];
 
   # this could be accomplished by updateAutotoolsGnuConfigScriptsHook, but that causes infinite recursion
   # necessary for FreeBSD code path in configure
