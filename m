From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/41] nixos-rebuild-ng: add message to help if the user forgot --ask-sudo-password
Date: Fri, 29 Nov 2024 20:13:53 +0000
Message-ID: <360215.patch.1e34a97f9f79@nixpkgs.nixlore.dev>
In-Reply-To: <360215@nixpkgs.nixlore.dev>
References: <360215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360215/commits/1e34a97f9f793110ecfc9f5f08a9e86961ad0d57
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../src/nixos_rebuild/process.py              | 30 ++++++++++++-------
 1 file changed, 19 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/process.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/process.py
index 91a9f04593c8..a64905d7d3bc 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/process.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/process.py
@@ -102,14 +102,22 @@ def run_wrapper(
 
     logger.debug("calling run with args=%s, extra_env=%s", args, extra_env)
 
-    return subprocess.run(
-        args,
-        check=check,
-        env=env,
-        input=input,
-        # Hope nobody is using NixOS with non-UTF8 encodings, but "surrogateescape"
-        # should still work in those systems.
-        text=True,
-        errors="surrogateescape",
-        **kwargs,
-    )
+    try:
+        return subprocess.run(
+            args,
+            check=check,
+            env=env,
+            input=input,
+            # Hope nobody is using NixOS with non-UTF8 encodings, but "surrogateescape"
+            # should still work in those systems.
+            text=True,
+            errors="surrogateescape",
+            **kwargs,
+        )
+    except subprocess.CalledProcessError as ex:
+        if sudo and remote:
+            logger.error(
+                "while running command with remote sudo, did you forget to use "
+                + "--ask-sudo-password?"
+            )
+        raise ex
