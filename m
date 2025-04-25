From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] apksigner: 34.0.5-unstable-2024-03-06 -> 35.0.6-unstable-2024-11-15
Date: Fri, 25 Apr 2025 17:06:13 +0000
Message-ID: <401142.c2830963788@nixpkgs.nixlore.dev>
In-Reply-To: <401142@nixpkgs.nixlore.dev>
References: <401142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401142#issuecomment-2830963788
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's just Gradle being broken on Darwin. I don't know how to fix it, but it affects many packages.
```
Running phase: buildPhase

Welcome to Gradle 8.13!

Here are the highlights of this release:
 - Daemon JVM auto-provisioning
 - Enhancements for Scala plugin and JUnit testing
 - Improvements for build authors and plugin developers

For more details see https://docs.gradle.org/8.13/release-notes.html

To honour the JVM settings for this build a single-use Daemon process will be forked. For more on this, please refer to https://docs.gradle.org/8.13/userguide/gradle_daemon.html#sec:disabling_the_daemon in the Gradle documentation.

FAILURE: Build failed with an exception.

* What went wrong:
Could not connect to the Gradle daemon.
Daemon uid: 4bc55976-fcd0-4d38-873a-fbdc4c1545d6 with diagnostics:
Daemon pid: 75385
  log file: /private/tmp/nix-build-apksigner-35.0.6.drv-0/tmp.63RGkVnYsl/daemon/8.13/daemon-75385.out.log
```
```
----- Last 20 lines from daemon log file - daemon-75385.out.log -----
2025-04-25T17:01:12.241+0000 [DEBUG] [org.gradle.internal.remote.internal.inet.InetAddresses] Ignoring remote address on loopback interface /fe80:0:0:0:0:0:0:1%lo0
2025-04-25T17:01:12.241+0000 [DEBUG] [org.gradle.internal.remote.internal.inet.InetAddresses] Adding loopback address /0:0:0:0:0:0:0:1%lo0
2025-04-25T17:01:12.241+0000 [DEBUG] [org.gradle.internal.remote.internal.inet.InetAddresses] Adding loopback address /127.0.0.1
2025-04-25T17:01:12.272+0000 [INFO] [org.gradle.launcher.daemon.server.Daemon] start() called on daemon - DefaultDaemonContext[uid=4bc55976-fcd0-4d38-873a-fbdc4c1545d6,javaHome=/nix/store/36yvq3c4i9qcqhm4n37v5qnk5sqjy5iq-zulu-ca-jdk-21.0
.4/Library/Java/JavaVirtualMachines/zulu-21.jdk/Contents/Home,javaVersion=21,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/private/tmp/nix-build-apksigner-35.0.6.drv-0/tmp.63RGkVnYsl/daemon,pid=75385,idleTimeout=120000,priority=NORMAL
,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-XX:MaxMetaspaceSize=384m,-XX:+HeapDumpOnOutOfMemoryError,-Xms256m,-Xmx512m,-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/private/tmp/nix-build-apksigner-35.0.6.dr
v-0/tmp.cvh9PR4bUo/keystore,-Djavax.net.ssl.trustStorePassword=BLIJSGEAXHSIKQIV,-Duser.country=DE,-Duser.language=en,-Duser.variant]
2025-04-25T17:01:12.294+0000 [DEBUG] [org.gradle.internal.remote.internal.inet.TcpIncomingConnector] Listening on [6d366704-46b1-4be5-889c-c2ddf5b1d188 port:56286, addresses:[localhost/127.0.0.1]].
2025-04-25T17:01:12.299+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] Daemon starting at: Fri Apr 25 17:01:12 UTC 2025, with address: [6d366704-46b1-4be5-889c-c2ddf5b1d188 port:56286, addresses:[localhost/127.0.0.1]]
2025-04-25T17:01:12.300+0000 [INFO] [org.gradle.launcher.daemon.server.DaemonRegistryUpdater] Advertising the daemon address to the clients: [6d366704-46b1-4be5-889c-c2ddf5b1d188 port:56286, addresses:[localhost/127.0.0.1]]
2025-04-25T17:01:12.300+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonRegistryUpdater] Advertised daemon context: DefaultDaemonContext[uid=4bc55976-fcd0-4d38-873a-fbdc4c1545d6,javaHome=/nix/store/36yvq3c4i9qcqhm4n37v5qnk5sqjy5iq-
zulu-ca-jdk-21.0.4/Library/Java/JavaVirtualMachines/zulu-21.jdk/Contents/Home,javaVersion=21,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/private/tmp/nix-build-apksigner-35.0.6.drv-0/tmp.63RGkVnYsl/daemon,pid=75385,idleTimeout=120000
,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-XX:MaxMetaspaceSize=384m,-XX:+HeapDumpOnOutOfMemoryError,-Xms256m,-Xmx512m,-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/private/tmp/nix-build-apk
signer-35.0.6.drv-0/tmp.cvh9PR4bUo/keystore,-Djavax.net.ssl.trustStorePassword=BLIJSGEAXHSIKQIV,-Duser.country=DE,-Duser.language=en,-Duser.variant]
2025-04-25T17:01:12.300+0000 [DEBUG] [org.gradle.launcher.daemon.registry.PersistentDaemonRegistry] Storing daemon address: [6d366704-46b1-4be5-889c-c2ddf5b1d188 port:56286, addresses:[localhost/127.0.0.1]], context: DefaultDaemonContext
[uid=4bc55976-fcd0-4d38-873a-fbdc4c1545d6,javaHome=/nix/store/36yvq3c4i9qcqhm4n37v5qnk5sqjy5iq-zulu-ca-jdk-21.0.4/Library/Java/JavaVirtualMachines/zulu-21.jdk/Contents/Home,javaVersion=21,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/
private/tmp/nix-build-apksigner-35.0.6.drv-0/tmp.63RGkVnYsl/daemon,pid=75385,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-XX:MaxMetaspaceSize=384m,-XX:+HeapDumpOnOutOfMemoryErro
r,-Xms256m,-Xmx512m,-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/private/tmp/nix-build-apksigner-35.0.6.drv-0/tmp.cvh9PR4bUo/keystore,-Djavax.net.ssl.trustStorePassword=BLIJSGEAXHSIKQIV,-Duser.country=DE,-Duser.language=en,-Duser.va
riant]
2025-04-25T17:01:12.305+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2025-04-25T17:01:12.307+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2025-04-25T17:01:12.308+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2025-04-25T17:01:12.308+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2025-04-25T17:01:12.309+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2025-04-25T17:01:12.310+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2025-04-25T17:01:12.311+0000 [LIFECYCLE] [org.gradle.launcher.daemon.server.Daemon] Daemon server started.
2025-04-25T17:01:12.312+0000 [DEBUG] [org.gradle.launcher.daemon.bootstrap.DaemonStartupCommunication] Completed writing the daemon greeting. Closing streams...
2025-04-25T17:01:12.321+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] stopOnExpiration() called on daemon
2025-04-25T17:01:12.323+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] awaitExpiration() called on daemon
2025-04-25T17:01:12.323+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonStateCoordinator] daemon is running. Sleeping until state changes.----- End of the daemon log -----
```
