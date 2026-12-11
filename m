From: "adomixaszvers" <adomixaszvers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dbeaver-bin: depends on jkd21 but requires jdk25
Date: Fri, 11 Dec 2026 17:24:03 +0000
Message-ID: <600917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/600917
X-GitHub-Login: adomixaszvers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211172403.lvXz0_hNIm3cIEOaZ6iR9W-R4j_B_1BUyS2Zo1pV2SY@z>

### Nixpkgs version

- Unstable (27.05)

### Describe the bug

The package src was updated in https://github.com/NixOS/nixpkgs/pull/598391. Release notes https://github.com/dbeaver/dbeaver/releases/tag/26.3.0 mention that 

> DBeaver now requires Java 25 to run

but it still depends on openjdk21.

### Steps to reproduce

nix run nixpkgs/a349d4b3ce421fa2a68b233bf13609665ebf0884\#dbeaver-bin (the latest nixos-unstable at the time of writing)

### Minimal reproducer

```nix

```

### Expected behaviour

It launches with jdk25

### Screenshots

_No response_

### Relevant log output

```console
JVM terminated. Exit code=1
/nix/store/fizxgwxkgrihjizrk5wfq82p587kfaih-openjdk-21.0.13.1+2/bin/java
-XX:+IgnoreUnrecognizedVMOptions
-Dosgi.requiredJavaVersion=25
-Dfile.encoding=UTF-8
--sun-misc-unsafe-memory-access=allow
--enable-native-access=ALL-UNNAMED
--add-modules=ALL-DEFAULT
--add-opens=java.base/java.io=ALL-UNNAMED
--add-opens=java.base/java.lang=ALL-UNNAMED
--add-opens=java.base/java.lang.reflect=ALL-UNNAMED
--add-opens=java.base/java.net=ALL-UNNAMED
--add-opens=java.base/java.nio=ALL-UNNAMED
--add-opens=java.base/java.nio.charset=ALL-UNNAMED
--add-opens=java.base/java.text=ALL-UNNAMED
--add-opens=java.base/java.time=ALL-UNNAMED
--add-opens=java.base/java.util=ALL-UNNAMED
--add-opens=java.base/java.util.concurrent=ALL-UNNAMED
--add-opens=java.base/java.util.concurrent.atomic=ALL-UNNAMED
--add-opens=java.base/jdk.internal.vm=ALL-UNNAMED
--add-opens=java.base/jdk.internal.misc=ALL-UNNAMED
--add-opens=java.base/sun.nio.ch=ALL-UNNAMED
--add-opens=java.base/sun.nio.fs=ALL-UNNAMED
--add-opens=java.base/sun.security.ssl=ALL-UNNAMED
--add-opens=java.base/sun.security.util=ALL-UNNAMED
--add-opens=java.security.jgss/sun.security.jgss=ALL-UNNAMED
--add-opens=java.security.jgss/sun.security.krb5=ALL-UNNAMED
--add-opens=java.desktop/java.awt=ALL-UNNAMED
--add-opens=java.desktop/java.awt.peer=ALL-UNNAMED
--add-opens=java.sql/java.sql=ALL-UNNAMED
-Xms64m
-Xmx1024m
-Ddbeaver.distribution.type=tarball
-jar /nix/store/a49irzxj35z863ib7kxms9sv3skys8kd-dbeaver-bin-26.3.0/opt/dbeaver//plugins/org.jkiss.dbeaver.launcher_1.0.66.202611300918.jar
-os linux
-ws gtk
-arch x86_64
-showsplash
-launcher /nix/store/a49irzxj35z863ib7kxms9sv3skys8kd-dbeaver-bin-26.3.0/opt/dbeaver/dbeaver
-name Dbeaver
--launcher.library /nix/store/a49irzxj35z863ib7kxms9sv3skys8kd-dbeaver-bin-26.3.0/opt/dbeaver//plugins/org.eclipse.equinox.launcher.gtk.linux.x86_64_1.2.1700.v20261028-1246/eclipse_11928.so
-startup /nix/store/a49irzxj35z863ib7kxms9sv3skys8kd-dbeaver-bin-26.3.0/opt/dbeaver//plugins/org.jkiss.dbeaver.launcher_1.0.66.202611300918.jar
--launcher.overrideVmargs
-exitdata 3
-vm /nix/store/fizxgwxkgrihjizrk5wfq82p587kfaih-openjdk-21.0.13.1+2/bin/java
-vmargs
-XX:+IgnoreUnrecognizedVMOptions
-Dosgi.requiredJavaVersion=25
-Dfile.encoding=UTF-8
--sun-misc-unsafe-memory-access=allow
--enable-native-access=ALL-UNNAMED
--add-modules=ALL-DEFAULT
--add-opens=java.base/java.io=ALL-UNNAMED
--add-opens=java.base/java.lang=ALL-UNNAMED
--add-opens=java.base/java.lang.reflect=ALL-UNNAMED
--add-opens=java.base/java.net=ALL-UNNAMED
--add-opens=java.base/java.nio=ALL-UNNAMED
--add-opens=java.base/java.nio.charset=ALL-UNNAMED
--add-opens=java.base/java.text=ALL-UNNAMED
--add-opens=java.base/java.time=ALL-UNNAMED
--add-opens=java.base/java.util=ALL-UNNAMED
--add-opens=java.base/java.util.concurrent=ALL-UNNAMED
--add-opens=java.base/java.util.concurrent.atomic=ALL-UNNAMED
--add-opens=java.base/jdk.internal.vm=ALL-UNNAMED
--add-opens=java.base/jdk.internal.misc=ALL-UNNAMED
--add-opens=java.base/sun.nio.ch=ALL-UNNAMED
--add-opens=java.base/sun.nio.fs=ALL-UNNAMED
--add-opens=java.base/sun.security.ssl=ALL-UNNAMED
--add-opens=java.base/sun.security.util=ALL-UNNAMED
--add-opens=java.security.jgss/sun.security.jgss=ALL-UNNAMED
--add-opens=java.security.jgss/sun.security.krb5=ALL-UNNAMED
--add-opens=java.desktop/java.awt=ALL-UNNAMED
--add-opens=java.desktop/java.awt.peer=ALL-UNNAMED
--add-opens=java.sql/java.sql=ALL-UNNAMED
-Xms64m
-Xmx1024m
-Ddbeaver.distribution.type=tarball
-jar /nix/store/a49irzxj35z863ib7kxms9sv3skys8kd-dbeaver-bin-26.3.0/opt/dbeaver//plugins/org.jkiss.dbeaver.launcher_1.0.66.202611300918.jar
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.66, NixOS, 27.05 (Axolotl), 27.05.20261202.8889580`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.6`
 - nixpkgs: `/nix/store/agx186f1zsr1bwdq57bf1mcz1x4nr7x7-source`

### Notify maintainers

@gepbird 
@mkg20001 
@staticdev 
@yzx9 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/600917
