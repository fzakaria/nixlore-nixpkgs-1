From: "spacebanana420" <spacebanana420@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: scala-cli fails to build projects when using the --jvm argument
Date: Thu, 08 Feb 2024 16:13:48 +0000
Message-ID: <287268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/287268
X-GitHub-Login: spacebanana420
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Regardless of what project of mine I build with, scala-cli fails to build a software project with the ```--jvm``` argument, with the following error happenng:
```console
[space@CirnOS:~/Software/tanuki launcher]$ scala-cli --power package src --assembly --preamble=false --jvm 8 -o test.jar

Downloading JVM 8
Error: java.io.IOException: Cannot run program "/home/space/.cache/coursier/arc/https/github.com/adoptium/temurin8-binaries/releases/download/jdk8u402-b06/OpenJDK8U-jdk_x64_linux_hotspot_8u402b06.tar.gz/jdk8u402-b06/bin/java" (in directory "/home/space/Software/tanuki launcher"): error=2, No such file or directory
For more details, please see '/home/space/Software/tanuki launcher/src/.scala-build/stacktraces/1707408094-13360844570903818234.log'
```
The log file created shows the following:
```
java.io.IOException: Cannot run program "/home/space/.cache/coursier/arc/https/github.com/adoptium/temurin8-binaries/releases/download/jdk8u402-b06/OpenJDK8U-jdk_x64_linux_hotspot_8u402b06.tar.gz/jdk8u402-b06/bin/java" (in directory "/home/space/Software/tanuki launcher"): error=2, No such file or directory
  java.base@17.0.6/java.lang.ProcessBuilder.start(ProcessBuilder.java:1143)
  java.base@17.0.6/java.lang.ProcessBuilder.start(ProcessBuilder.java:1073)
  os.proc.proc$lzyINIT1$1(ProcessOps.scala:134)
  os.proc.proc$1(ProcessOps.scala:139)
  os.proc.spawn(ProcessOps.scala:141)
  os.proc.call(ProcessOps.scala:80)
  scala.build.internal.OsLibc$.javaVersion(OsLibc.scala:88)
  scala.build.internal.OsLibc$.javaHomeVersion(OsLibc.scala:103)
  scala.cli.commands.shared.SharedOptions.$anonfun$33$$anonfun$1(SharedOptions.scala:532)
  scala.Option.map(Option.scala:242)
  scala.cli.commands.shared.SharedOptions.$anonfun$33(SharedOptions.scala:536)
  scala.Option.orElse(Option.scala:477)
  scala.cli.commands.shared.SharedOptions.bloopRifleConfig$$anonfun$1(SharedOptions.scala:537)
  scala.build.EitherCps$Helper.apply(EitherCps.scala:19)
  scala.cli.commands.shared.SharedOptions.bloopRifleConfig(SharedOptions.scala:547)
  scala.cli.commands.shared.SharedOptions.compilerMaker(SharedOptions.scala:556)
  scala.cli.commands.package0.PackageOptions.compilerMaker$$anonfun$1(PackageOptions.scala:253)
  scala.build.EitherCps$Helper.apply(EitherCps.scala:19)
  scala.cli.commands.package0.PackageOptions.compilerMaker(PackageOptions.scala:258)
  scala.cli.commands.package0.Package$.runCommand(Package.scala:79)
  scala.cli.commands.package0.Package$.runCommand(Package.scala:71)
  scala.cli.commands.ScalaCommand.run(ScalaCommand.scala:368)
  scala.cli.commands.ScalaCommand.run(ScalaCommand.scala:350)
  caseapp.core.app.CaseApp.main(CaseApp.scala:150)
  scala.cli.commands.ScalaCommand.main(ScalaCommand.scala:335)
  caseapp.core.app.CommandsEntryPoint.main(CommandsEntryPoint.scala:120)
  scala.cli.ScalaCliCommands.main(ScalaCliCommands.scala:125)
  scala.cli.ScalaCli$.main0(ScalaCli.scala:269)
  scala.cli.ScalaCli$.main(ScalaCli.scala:108)
  scala.cli.ScalaCli.main(ScalaCli.scala)
java.io.IOException: error=2, No such file or directory
  java.base@17.0.6/java.lang.ProcessImpl.forkAndExec(ProcessImpl.java)
  java.base@17.0.6/java.lang.ProcessImpl.<init>(ProcessImpl.java:314)
  java.base@17.0.6/java.lang.ProcessImpl.start(ProcessImpl.java:244)
  java.base@17.0.6/java.lang.ProcessBuilder.start(ProcessBuilder.java:1110)
  java.base@17.0.6/java.lang.ProcessBuilder.start(ProcessBuilder.java:1073)
  os.proc.proc$lzyINIT1$1(ProcessOps.scala:134)
  os.proc.proc$1(ProcessOps.scala:139)
  os.proc.spawn(ProcessOps.scala:141)
  os.proc.call(ProcessOps.scala:80)
  scala.build.internal.OsLibc$.javaVersion(OsLibc.scala:88)
  scala.build.internal.OsLibc$.javaHomeVersion(OsLibc.scala:103)
  scala.cli.commands.shared.SharedOptions.$anonfun$33$$anonfun$1(SharedOptions.scala:532)
  scala.Option.map(Option.scala:242)
  scala.cli.commands.shared.SharedOptions.$anonfun$33(SharedOptions.scala:536)
  scala.Option.orElse(Option.scala:477)
  scala.cli.commands.shared.SharedOptions.bloopRifleConfig$$anonfun$1(SharedOptions.scala:537)
  scala.build.EitherCps$Helper.apply(EitherCps.scala:19)
  scala.cli.commands.shared.SharedOptions.bloopRifleConfig(SharedOptions.scala:547)
  scala.cli.commands.shared.SharedOptions.compilerMaker(SharedOptions.scala:556)
  scala.cli.commands.package0.PackageOptions.compilerMaker$$anonfun$1(PackageOptions.scala:253)
  scala.build.EitherCps$Helper.apply(EitherCps.scala:19)
  scala.cli.commands.package0.PackageOptions.compilerMaker(PackageOptions.scala:258)
  scala.cli.commands.package0.Package$.runCommand(Package.scala:79)
  scala.cli.commands.package0.Package$.runCommand(Package.scala:71)
  scala.cli.commands.ScalaCommand.run(ScalaCommand.scala:368)
  scala.cli.commands.ScalaCommand.run(ScalaCommand.scala:350)
  caseapp.core.app.CaseApp.main(CaseApp.scala:150)
  scala.cli.commands.ScalaCommand.main(ScalaCommand.scala:335)
  caseapp.core.app.CommandsEntryPoint.main(CommandsEntryPoint.scala:120)
  scala.cli.ScalaCliCommands.main(ScalaCliCommands.scala:125)
  scala.cli.ScalaCli$.main0(ScalaCli.scala:269)
  scala.cli.ScalaCli$.main(ScalaCli.scala:108)
  scala.cli.ScalaCli.main(ScalaCli.scala)
```
I'm not sure if this is a downstream problem, or an upstream problem that has been or will be fixed.

### Steps To Reproduce

1. Use NixOS stable
2. Install the ```scala-cli``` package
3. Build a software project with the ```--jvm``` argument

Example command: ```scala-cli --power package src --assembly --preamble=false --jvm 8 -o test.jar```
### Expected behavior
After downloading the specified JVM version, the project is supposed to compile successfully

### Notify maintainers
@kubukoz

### Metadata
```console
[space@CirnOS:~/Software/tanuki launcher]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.7.2, NixOS, 23.11 (Tapir), 23.11.3805.53fbe41cf76b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(space): `"nixos"`
 - channels(root): `"nixos-23.11, unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/287268
