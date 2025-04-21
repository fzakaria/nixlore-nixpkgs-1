From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freerouting: init at 2.1.0
Date: Mon, 21 Apr 2025 22:12:37 +0000
Message-ID: <371943.c2819602759@nixpkgs.nixlore.dev>
In-Reply-To: <371943@nixpkgs.nixlore.dev>
References: <371943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371943#issuecomment-2819602759
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In my config I have `nix.settings.sandbox = true` and it builds fine for me. I purged my store of all freerouting related paths and rebuilt and don't get hit this issue.

Are you using darwin?

From the darwin community builder:
```
glepage@darwin01 ~ [1]> nix build github:srounce/nixpkgs/init-freerouting#freerouting
error: builder for '/nix/store/q8bfhlx099w05mclr5afmw2lg16h6h5y-freerouting-2.1.0.drv' failed with exit code 1;
       last 25 log lines:
       > 2025-04-21T22:03:48.768+0000 [DEBUG] [org.gradle.internal.remote.internal.inet.InetAddresses] Adding loopback address /127.0.0.1
       > 2025-04-21T22:03:48.789+0000 [INFO] [org.gradle.launcher.daemon.server.Daemon] start() called on daemon - DefaultDaemonContext[uid=1d985e84-7801-439c-ac5d-62e989102927,javaHome=/nix/store/36yvq3c4i9qcqhm4n37v5qnk5sqjy5iq-zulu-ca-jdk-21.0.4/Library/Java/JavaVirtualMachines/zulu-21.jdk/Contents/Home,javaVersion=21,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/private/tmp/nix-build-freerouting-2.1.0.drv-0/tmp.aEQ7GayI1Y/daemon,pid=94628,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-XX:MaxMetaspaceSize=384m,-XX:+HeapDumpOnOutOfMemoryError,-Xms256m,-Xmx512m,-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/private/tmp/nix-build-freerouting-2.1.0.drv-0/tmp.PPZI9ZhCpp/keystore,-Djavax.net.ssl.trustStorePassword=UBTDUDMSOKHXNGAL,-Duser.country=DE,-Duser.language=en,-Duser.variant]
       > 2025-04-21T22:03:48.803+0000 [DEBUG] [org.gradle.internal.remote.internal.inet.TcpIncomingConnector] Listening on [0200ecc4-b51a-40ba-8de6-5ea4dbf9ea0b port:54918, addresses:[localhost/127.0.0.1]].
       > 2025-04-21T22:03:48.806+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] Daemon starting at: Mon Apr 21 22:03:48 UTC 2025, with address: [0200ecc4-b51a-40ba-8de6-5ea4dbf9ea0b port:54918, addresses:[localhost/127.0.0.1]]
       > 2025-04-21T22:03:48.807+0000 [INFO] [org.gradle.launcher.daemon.server.DaemonRegistryUpdater] Advertising the daemon address to the clients: [0200ecc4-b51a-40ba-8de6-5ea4dbf9ea0b port:54918, addresses:[localhost/127.0.0.1]]
       > 2025-04-21T22:03:48.807+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonRegistryUpdater] Advertised daemon context: DefaultDaemonContext[uid=1d985e84-7801-439c-ac5d-62e989102927,javaHome=/nix/store/36yvq3c4i9qcqhm4n37v5qnk5sqjy5iq-zulu-ca-jdk-21.0.4/Library/Java/JavaVirtualMachines/zulu-21.jdk/Contents/Home,javaVersion=21,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/private/tmp/nix-build-freerouting-2.1.0.drv-0/tmp.aEQ7GayI1Y/daemon,pid=94628,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-XX:MaxMetaspaceSize=384m,-XX:+HeapDumpOnOutOfMemoryError,-Xms256m,-Xmx512m,-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/private/tmp/nix-build-freerouting-2.1.0.drv-0/tmp.PPZI9ZhCpp/keystore,-Djavax.net.ssl.trustStorePassword=UBTDUDMSOKHXNGAL,-Duser.country=DE,-Duser.language=en,-Duser.variant]
       > 2025-04-21T22:03:48.807+0000 [DEBUG] [org.gradle.launcher.daemon.registry.PersistentDaemonRegistry] Storing daemon address: [0200ecc4-b51a-40ba-8de6-5ea4dbf9ea0b port:54918, addresses:[localhost/127.0.0.1]], context: DefaultDaemonContext[uid=1d985e84-7801-439c-ac5d-62e989102927,javaHome=/nix/store/36yvq3c4i9qcqhm4n37v5qnk5sqjy5iq-zulu-ca-jdk-21.0.4/Library/Java/JavaVirtualMachines/zulu-21.jdk/Contents/Home,javaVersion=21,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/private/tmp/nix-build-freerouting-2.1.0.drv-0/tmp.aEQ7GayI1Y/daemon,pid=94628,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-XX:MaxMetaspaceSize=384m,-XX:+HeapDumpOnOutOfMemoryError,-Xms256m,-Xmx512m,-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/private/tmp/nix-build-freerouting-2.1.0.drv-0/tmp.PPZI9ZhCpp/keystore,-Djavax.net.ssl.trustStorePassword=UBTDUDMSOKHXNGAL,-Duser.country=DE,-Duser.language=en,-Duser.variant]
       > 2025-04-21T22:03:48.810+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
       > 2025-04-21T22:03:48.811+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
       > 2025-04-21T22:03:48.811+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
       > 2025-04-21T22:03:48.811+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
       > 2025-04-21T22:03:48.812+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
       > 2025-04-21T22:03:48.812+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
       > 2025-04-21T22:03:48.812+0000 [LIFECYCLE] [org.gradle.launcher.daemon.server.Daemon] Daemon server started.
       > 2025-04-21T22:03:48.813+0000 [DEBUG] [org.gradle.launcher.daemon.bootstrap.DaemonStartupCommunication] Completed writing the daemon greeting. Closing streams...
       > 2025-04-21T22:03:48.816+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] stopOnExpiration() called on daemon
       > 2025-04-21T22:03:48.817+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] awaitExpiration() called on daemon
       > 2025-04-21T22:03:48.817+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonStateCoordinator] daemon is running. Sleeping until state changes.----- End of the daemon log -----
       >
       >
       > * Try:
       > > Run with --stacktrace option to get the stack trace.
       > > Run with --info or --debug option to get more log output.
       > > Run with --scan to get full insights.
       > > Get more help at https://help.gradle.org.
       For full logs, run:
         nix log /nix/store/q8bfhlx099w05mclr5afmw2lg16h6h5y-freerouting-2.1.0.drv

glepage@darwin01 ~ [1]> nix build github:srounce/nixpkgs/init-freerouting#freerouting --option sandbox false --print-out-paths
/nix/store/xqfdrj0z7qyg1wd4dh358ksjfmhhfykw-freerouting-2.1.0
```

Anyway, as `__darwinAllowLocalNetworking` is already enabled, I'm scared we can't do much more here.
