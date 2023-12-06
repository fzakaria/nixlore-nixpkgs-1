From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: graalvm-ce: libstdc++.so.6 is not available to JNI Libraries
Date: Wed, 06 Dec 2023 12:39:51 +0000
Message-ID: <272464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272464
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I am trying to run a specific Java program with the `java` from pkgs.graalvm-ce. This program terminates with an error stating `libstdc++.so.6: cannot open shared object file`. The Java Program depends on a Java Library (`org.rocksdb:rocksdbjni:7.9.2`), that in turn depends on `libstdc++.so.6`.

### Steps To Reproduce
Steps to reproduce the behavior:
1. clone [my jni-problem-reproducer](https://github.com/PeerM/jni-problem-reproducer)
2. execute the nix-shell/ bash script `reproduce` in the root of the git repo
3. observe the output of maven states `BUILD FAILURE`

Alternatively
1.  clone [my jni-problem-reproducer](https://github.com/PeerM/jni-problem-reproducer)
2. open a nix shell with the packages `graalvm-ce` and `maven`
3. execute the command `mvn compile exec:java`
4. observe the output of maven states `BUILD FAILURE`

### Expected behavior
I expect that the reproducer java programs runs successfully, meaning that the output of `./reproduce` contains the strings "The Reproducer Java Program ran successfully" and "BUILD SUCCESS"

### Screenshots
```console
office@Beast:~/repos/playground/jni-problem-reproducer$ nix-shell -p graalvm-ce maven

[nix-shell:~/repos/playground/jni-problem-reproducer]$ mvn compile exec:java
[INFO] Scanning for projects...
[WARNING] 
[WARNING] Some problems were encountered while building the effective model for de.ippen-digital:jni-problem-reproducer:jar:1.0-SNAPSHOT
[WARNING] 'build.plugins.plugin.version' for org.apache.maven.plugins:maven-compiler-plugin is missing. @ line 24, column 21
[WARNING] 
[WARNING] It is highly recommended to fix these problems because they threaten the stability of your build.
[WARNING] 
[WARNING] For this reason, future Maven versions might no longer support building such malformed projects.
[WARNING] 
[INFO] 
[INFO] --------------< de.ippen-digital:jni-problem-reproducer >---------------
[INFO] Building jni-problem-reproducer 1.0-SNAPSHOT
[INFO]   from pom.xml
[INFO] --------------------------------[ jar ]---------------------------------
[INFO] 
[INFO] --- resources:3.3.1:resources (default-resources) @ jni-problem-reproducer ---
[WARNING] Using platform encoding (UTF-8 actually) to copy filtered resources, i.e. build is platform dependent!
[INFO] skip non existing resourceDirectory /home/office/repos/playground/jni-problem-reproducer/src/main/resources
[INFO] 
[INFO] --- compiler:3.11.0:compile (default-compile) @ jni-problem-reproducer ---
[INFO] Changes detected - recompiling the module! :source
[WARNING] File encoding has not been set, using platform encoding UTF-8, i.e. build is platform dependent!
[INFO] Compiling 1 source file with javac [debug target 1.9] to target/classes
[WARNING] Systemmodulpfad nicht zusammen mit -source 9 festgelegt
[INFO] 
[INFO] --- exec:3.1.0:java (default-cli) @ jni-problem-reproducer ---
[WARNING] 
java.lang.UnsatisfiedLinkError: /tmp/librocksdbjni132449592845745308.so: libstdc++.so.6: cannot open shared object file: No such file or directory
    at jdk.internal.loader.NativeLibraries.load (Native Method)
    at jdk.internal.loader.NativeLibraries$NativeLibraryImpl.open (NativeLibraries.java:331)
    at jdk.internal.loader.NativeLibraries.loadLibrary (NativeLibraries.java:197)
    at jdk.internal.loader.NativeLibraries.loadLibrary (NativeLibraries.java:139)
    at java.lang.ClassLoader.loadLibrary (ClassLoader.java:2418)
    at java.lang.Runtime.load0 (Runtime.java:852)
    at java.lang.System.load (System.java:2021)
    at org.rocksdb.NativeLibraryLoader.loadLibraryFromJar (NativeLibraryLoader.java:102)
    at org.rocksdb.NativeLibraryLoader.loadLibrary (NativeLibraryLoader.java:82)
    at org.rocksdb.RocksDB.loadLibrary (RocksDB.java:70)
    at org.rocksdb.RocksDB.<clinit> (RocksDB.java:39)
    at LoadRocksDB.main (LoadRocksDB.java:5)
    at org.codehaus.mojo.exec.ExecJavaMojo$1.run (ExecJavaMojo.java:279)
    at java.lang.Thread.run (Thread.java:1583)
[INFO] ------------------------------------------------------------------------
[INFO] BUILD FAILURE
[INFO] ------------------------------------------------------------------------
[INFO] Total time:  0.942 s
[INFO] Finished at: 2023-12-06T13:37:34+01:00
[INFO] ------------------------------------------------------------------------
[ERROR] Failed to execute goal org.codehaus.mojo:exec-maven-plugin:3.1.0:java (default-cli) on project jni-problem-reproducer: An exception occurred while executing the Java class. /tmp/librocksdbjni132449592845745308.so: libstdc++.so.6: cannot open shared object file: No such file or directory -> [Help 1]
[ERROR] 
[ERROR] To see the full stack trace of the errors, re-run Maven with the -e switch.
[ERROR] Re-run Maven using the -X switch to enable full debug logging.
[ERROR] 
[ERROR] For more information about the errors and possible solutions, please read the following articles:
[ERROR] [Help 1] http://cwiki.apache.org/confluence/display/MAVEN/MojoExecutionException

[nix-shell:~/repos/playground/jni-problem-reproducer]$ 
```
### Additional context
- I am using nixpkgs-unstable
- The `libstdc++.so.6` is required to be part of the classpath at runtime (of the java program)

### Notify maintainers

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/2bk3cqpj26fi3fwgshgg3k0fxwz0h55g-nix-info
copying path '/nix/store/2bk3cqpj26fi3fwgshgg3k0fxwz0h55g-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.5.0-13-generic, Ubuntu, 23.10 (Mantic Minotaur), nobuild`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - channels(office): `"home-manager, nixpkgs"`
 - nixpkgs: `/home/office/.nix-defexpr/channels/nixpkgs`
```
```console
[user@system:~]$office@Beast:~$ nix-instantiate --eval -E '(import <nixpkgs> {}).lib.version'
"24.05pre556102.09ec6a0881e1"
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/272464
