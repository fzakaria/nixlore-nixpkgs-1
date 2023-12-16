From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] gradle: add setup hook
Date: Sat, 16 Dec 2023 08:26:00 +0000
Message-ID: <272380.c1858760474@nixpkgs.nixlore.dev>
In-Reply-To: <272380@nixpkgs.nixlore.dev>
References: <272380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272380#issuecomment-1858760474
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I worked around `error: creating directory '/tmp/nix-shell-1-0': Read-only file system` by:
```diff
--- a/pkgs/build-support/gradle/update-deps.nix
+++ b/pkgs/build-support/gradle/update-deps.nix
@@ -135,7 +135,7 @@ writeShellScript "fetch-deps.sh" ''
   # nsjail isn't necessary, it's only used to prevent messy build scripts from touching ~
   ${nsjail}/bin/nsjail \
     -N --keep_caps --chroot / --disable_rlimits \
-    -T /home -T /root -R ${path} \
+    -T /home -T /root -T /tmp -R ${path} \
     ${lib.escapeShellArgs (map (x: "-E${x}") keep)} \
     -E NIX_PATH=nixpkgs=${path} \
     ${gradleScript} "$source"
```
Then `updateDeps` fails with:
```
FAILURE: Build failed with an exception.

* What went wrong:
java.lang.NullPointerException (no error message)

* Try:
> Run with --stacktrace option to get the stack trace.
> Run with --info or --debug option to get more log output.
> Run with --scan to get full insights.
```
Full log with `--stacktrace` is [here](https://gist.github.com/wentasah/094093ef0ec02e95be2cf3a00a3e57ae). The stack trace starts with:
```
* Exception is:
java.lang.NullPointerException
	at net.rubygrapefruit.platform.internal.FileSystemList.add(FileSystemList.java:31)
	at net.rubygrapefruit.platform.internal.jni.PosixFileSystemFunctions.listFileSystems(Native Method)
	at net.rubygrapefruit.platform.internal.PosixFileSystems.getFileSystems(PosixFileSystems.java:30)
	at org.gradle.internal.watch.vfs.impl.DefaultWatchableFileSystemDetector.detectUnsupportedFileSystems(DefaultWatchableFileSystemDetector.java:62)
```
Perhaps, this is also related to the sandbox.
