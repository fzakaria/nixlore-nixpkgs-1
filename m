From: "sliedes" <sliedes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: neo4j: fails to start with default setup (`enable = true`)
Date: Wed, 05 Mar 2025 03:45:22 +0000
Message-ID: <387167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/387167
X-GitHub-Login: sliedes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

Given this config:

```nix
  services.neo4j = {
    enable = true;
  };
```

the neo4j systemd unit fails to start with this error:

```
neo4j: 2025-03-05 03:31:41.281+0000 INFO  Logging config in use: Embedded default config 'default-user-logs.xml'
neo4j: 2025-03-05 03:31:41.285+0000 INFO  Starting...
neo4j: 2025-03-05 03:31:41.877+0000 INFO  This instance is ServerId{85878a34} (85878a34-6d0a-44f1-9889-412f37b0458a)
neo4j: 2025-03-05 03:31:42.537+0000 INFO  ======== Neo4j 5.26.1 ========
neo4j: 2025-03-05 03:31:52.753+0000 ERROR Failed to start Neo4j on 127.0.0.1:7474.
neo4j: java.lang.RuntimeException: Error starting Neo4j database server at /var/lib/neo4j/data/databases
neo4j:         at org.neo4j.graphdb.facade.DatabaseManagementServiceFactory.startDatabaseServer(DatabaseManagementServiceFactory.java:288) ~[neo4j-5.26.1.jar:5.26.1]
neo4j:         at org.neo4j.graphdb.facade.DatabaseManagementServiceFactory.build(DatabaseManagementServiceFactory.java:223) ~[neo4j-5.26.1.jar:5.26.1]
neo4j:         at org.neo4j.server.CommunityBootstrapper.createNeo(CommunityBootstrapper.java:38) ~[neo4j-5.26.1.jar:5.26.1]
neo4j:         at org.neo4j.server.NeoBootstrapper.start(NeoBootstrapper.java:185) [neo4j-5.26.1.jar:5.26.1]
neo4j:         at org.neo4j.server.NeoBootstrapper.start(NeoBootstrapper.java:100) [neo4j-5.26.1.jar:5.26.1]
neo4j:         at org.neo4j.server.CommunityEntryPoint.main(CommunityEntryPoint.java:30) [neo4j-5.26.1.jar:5.26.1]
neo4j: Caused by: org.neo4j.kernel.lifecycle.LifecycleException: Component 'org.neo4j.bolt.BoltServer@7772d266' failed to initialize. Please see the attached cause exception "Requested encryption level OPTIONAL for Bolt connector but no SSL policy was given".
neo4j:         at org.neo4j.kernel.lifecycle.LifeSupport$LifecycleInstance.init(LifeSupport.java:334) ~[neo4j-common-5.26.1.jar:5.26.1]
neo4j:         at org.neo4j.kernel.lifecycle.LifeSupport.init(LifeSupport.java:56) ~[neo4j-common-5.26.1.jar:5.26.1]
neo4j:         at org.neo4j.kernel.lifecycle.LifeSupport.start(LifeSupport.java:85) ~[neo4j-common-5.26.1.jar:5.26.1]
neo4j:         at org.neo4j.graphdb.facade.DatabaseManagementServiceFactory.startDatabaseServer(DatabaseManagementServiceFactory.java:279) ~[neo4j-5.26.1.jar:5.26.1]
neo4j:         ... 5 more
neo4j: Caused by: java.lang.IllegalStateException: Requested encryption level OPTIONAL for Bolt connector but no SSL policy was given
neo4j:         at org.neo4j.bolt.BoltServer.init(BoltServer.java:297) ~[neo4j-bolt-5.26.1.jar:5.26.1]
neo4j:         at org.neo4j.kernel.lifecycle.LifeSupport$LifecycleInstance.init(LifeSupport.java:317) ~[neo4j-common-5.26.1.jar:5.26.1]
neo4j:         at org.neo4j.kernel.lifecycle.LifeSupport.init(LifeSupport.java:56) ~[neo4j-common-5.26.1.jar:5.26.1]
neo4j:         at org.neo4j.kernel.lifecycle.LifeSupport.start(LifeSupport.java:85) ~[neo4j-common-5.26.1.jar:5.26.1]
neo4j:         at org.neo4j.graphdb.facade.DatabaseManagementServiceFactory.startDatabaseServer(DatabaseManagementServiceFactory.java:279) ~[neo4j-5.26.1.jar:5.26.1]
neo4j:         ... 5 more
neo4j: 2025-03-05 03:31:52.756+0000 INFO  Neo4j Server shutdown initiated by request
neo4j: 2025-03-05 03:31:52.756+0000 INFO  Stopped.
neo4j: Neo4j web server failed to start. See log for more info.
neo4j: Run with '--verbose' for a more detailed error message.
systemd: neo4j.service: Main process exited, code=exited, status=1/FAILURE
```

### Steps to reproduce

1. Enable neo4j with `enable = true`
2. `systemd start neo4j`
3. `journalctl -u neo4j`

### Expected behaviour

neo4j starts, or if some more config is necessary for it to run, the nix code evaluation fails

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.17, NixOS, 25.05 (Warbler), 25.05.20250303.ba487db`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/7g9h6nlrx5h1lwqy4ghxvbhb7imm3vcb-source`

### Notify maintainers

@offlinehacker 
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/387167
