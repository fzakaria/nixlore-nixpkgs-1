From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freerouting: init at 2.1.0
Date: Wed, 08 Jan 2025 16:03:30 +0000
Message-ID: <371943.c2578045443@nixpkgs.nixlore.dev>
In-Reply-To: <371943@nixpkgs.nixlore.dev>
References: <371943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371943#issuecomment-2578045443
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails on darwin with:
```
FAILURE: Build failed with an exception.

* What went wrong:
Could not connect to the Gradle daemon.
Daemon uid: 653de0f8-27bb-46ff-ae67-e2a6fe7a8dc6 with diagnostics:
Daemon pid: 57193
  log file: /private/tmp/nix-build-freerouting-2.0.1.drv-0/tmp.sLoEo5zA1D/daemon/8.10.2/daemon-57193.out.log
----- Last 20 lines from daemon log file - daemon-57193.out.log -----
2025-01-08T15:59:56.597+0000 [DEBUG] [org.gradle.internal.remote.internal.inet.InetAddresses] Is this a loopback interface? true
2025-01-08T15:59:56.597+0000 [DEBUG] [org.gradle.internal.remote.internal.inet.InetAddresses] Ignoring remote address on loopback interface /fe80:0:0:0:0:0:0:1%lo0
2025-01-08T15:59:56.597+0000 [DEBUG] [org.gradle.internal.remote.internal.inet.InetAddresses] Adding loopback address /0:0:0:0:0:0:0:1%lo0
2025-01-08T15:59:56.597+0000 [DEBUG] [org.gradle.internal.remote.internal.inet.InetAddresses] Adding loopback address /127.0.0.1
2025-01-08T15:59:56.600+0000 [DEBUG] [org.gradle.internal.remote.internal.inet.TcpIncomingConnector] Listening on [d2ebafb0-e04b-4e15-aac2-226e3417a701 port:51399, addresses:[localh>
2025-01-08T15:59:56.606+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] Daemon starting at: Wed Jan 08 15:59:56 UTC 2025, with address: [d2ebafb0-e04b-4e15-aac2-226e3417a701>
2025-01-08T15:59:56.607+0000 [INFO] [org.gradle.launcher.daemon.server.DaemonRegistryUpdater] Advertising the daemon address to the clients: [d2ebafb0-e04b-4e15-aac2-226e3417a701 po>
2025-01-08T15:59:56.607+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonRegistryUpdater] Advertised daemon context: DefaultDaemonContext[uid=653de0f8-27bb-46ff-ae67-e2a6fe7a8d>
2025-01-08T15:59:56.608+0000 [DEBUG] [org.gradle.launcher.daemon.registry.PersistentDaemonRegistry] Storing daemon address: [d2ebafb0-e04b-4e15-aac2-226e3417a701 port:51399, address>
2025-01-08T15:59:56.624+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2025-01-08T15:59:56.646+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2025-01-08T15:59:56.650+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2025-01-08T15:59:56.653+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2025-01-08T15:59:56.653+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2025-01-08T15:59:56.656+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2025-01-08T15:59:56.656+0000 [LIFECYCLE] [org.gradle.launcher.daemon.server.Daemon] Daemon server started.
2025-01-08T15:59:56.666+0000 [DEBUG] [org.gradle.launcher.daemon.bootstrap.DaemonStartupCommunication] Completed writing the daemon greeting. Closing streams...
2025-01-08T15:59:56.674+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] stopOnExpiration() called on daemon
2025-01-08T15:59:56.682+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] awaitExpiration() called on daemon
2025-01-08T15:59:56.682+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonStateCoordinator] daemon is running. Sleeping until state changes.----- End of the daemon log -----
```

I cannot really help you on this... Maybe ask for help on the JVM matrix channel.
