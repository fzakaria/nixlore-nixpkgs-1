From: "cezdro" <cezdro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kas: No such file or directory: 'git'
Date: Fri, 21 Feb 2025 13:54:27 +0000
Message-ID: <383907.c2674614724@nixpkgs.nixlore.dev>
In-Reply-To: <383907@nixpkgs.nixlore.dev>
References: <383907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/383907#issuecomment-2674614724
X-GitHub-Login: cezdro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Update
I managed to solve this issue with the following patch:
fix-path.patch
```diff
diff --git a/kas/context.py b/kas/context.py
index 0b456ff..15399d5 100644
--- a/kas/context.py
+++ b/kas/context.py
@@ -131,7 +131,7 @@ class Context:
 
         for key in ['http_proxy', 'https_proxy', 'ftp_proxy', 'no_proxy',
                     'SSH_AUTH_SOCK',
-                    'BB_NUMBER_THREADS', 'PARALLEL_MAKE']:
+                    'BB_NUMBER_THREADS', 'PARALLEL_MAKE', 'PATH']:
             val = os.environ.get(key, None)
             if val:
                 self.environ[key] = val
diff --git a/kas/libkas.py b/kas/libkas.py
index d9db5c6..5bd4046 100644
--- a/kas/libkas.py
+++ b/kas/libkas.py
@@ -282,7 +282,7 @@ def get_build_environ(build_system):
         raise InitBuildEnvError('Did not find any init-build-env script')
 
     with tempfile.TemporaryDirectory() as temp_dir:
-        script = f"""#!/bin/bash
+        script = f"""#!/usr/bin/env bash
         set -e
         source {init_script} $1 > /dev/null
         env
@@ -293,7 +293,7 @@ def get_build_environ(build_system):
         get_bb_env_file.chmod(0o775)
 
         env = {}
-        env['PATH'] = '/usr/sbin:/usr/bin:/sbin:/bin'
+        env['PATH'] = os.environ['PATH']
 
         (_, output) = run_cmd([str(get_bb_env_file), get_context().build_dir],
                               cwd=init_repo.path, env=env)

```
However, now I have another problem:
```shell
$ kas build
2025-02-21 14:43:08 - INFO     - kas 4.7 started
2025-02-21 14:43:08 - WARNING  - kas: No supported distros found in ['nixos']. No default locales set.
2025-02-21 14:43:08 - INFO     - Cloning repository poky
2025-02-21 14:43:39 - INFO     - Repository poky already contains fb91a49387cfb0c8d48303bb3354325ba2a05587 as commit
2025-02-21 14:43:40 - INFO     - Repository poky checked out to fb91a49387cfb0c8d48303bb3354325ba2a05587
2025-02-21 14:43:40 - INFO     - /home/cezdro/dev/kas-test/build$ /home/cezdro/dev/kas-test/poky/bitbake/bin/bitbake -c build zlib-native
Please make sure locale 'en_US.UTF-8' is available on your system
2025-02-21 14:43:40 - ERROR    - Command "/home/cezdro/dev/kas-test/poky/bitbake/bin/bitbake -c build zlib-native" failed with error 1
```
Of course, I know that this is for another ticket, but I'm leaving it here to let know, that even with this patch, kas still isn't fully working.
