From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixos-rebuild-ng: alert user if we can't clean-up remote process
Date: Tue, 20 May 2025 18:24:57 +0000
Message-ID: <409147.patch.3bf9894d7682@nixpkgs.nixlore.dev>
In-Reply-To: <409147@nixpkgs.nixlore.dev>
References: <409147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409147/commits/3bf9894d7682c9e206f1b9ecaf58e505a22d2f06
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 062eaf7379974675dc6c00445f29ce2a4753db0b)
---
 .../src/nixos_rebuild/process.py              | 61 +++++++++++--------
 1 file changed, 37 insertions(+), 24 deletions(-)

diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/process.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/process.py
index b21010f54f40..d6d798fdc62d 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/process.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/process.py
@@ -179,27 +179,40 @@ def _kill_long_running_ssh_process(args: Args, remote: Remote) -> None:
     # its arguments as regex)
     quoted_args = re.escape(shlex.join(str(a) for a in args))
     logger.debug("killing remote process using pkill with args=%r", quoted_args)
-    r = subprocess.run(
-        [
-            "ssh",
-            *remote.opts,
-            *SSH_DEFAULT_OPTS,
-            remote.host,
-            "--",
-            "pkill",
-            "--signal",
-            "SIGINT",
-            "--full",
-            "--",
-            quoted_args,
-        ],
-        check=False,
-        capture_output=True,
-        text=True,
-    )
-    logger.debug(
-        "remote pkill captured output with stdout=%r, stderr=%r, returncode=%s",
-        r.stdout,
-        r.stderr,
-        r.returncode,
-    )
+    cleanup_interrupted = False
+
+    try:
+        r = subprocess.run(
+            [
+                "ssh",
+                *remote.opts,
+                *SSH_DEFAULT_OPTS,
+                remote.host,
+                "--",
+                "pkill",
+                "--signal",
+                "SIGINT",
+                "--full",
+                "--",
+                quoted_args,
+            ],
+            check=False,
+            capture_output=True,
+            text=True,
+        )
+        logger.debug(
+            "remote pkill captured output with stdout=%r, stderr=%r, returncode=%s",
+            r.stdout,
+            r.stderr,
+            r.returncode,
+        )
+    except KeyboardInterrupt:
+        cleanup_interrupted = True
+        raise
+    finally:
+        if cleanup_interrupted or r.returncode:
+            logger.warning(
+                "could not clean-up remote process, the command %s may still be running in host '%s'",
+                args,
+                remote.host,
+            )
