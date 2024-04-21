From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jedit: 5.2.0 -> 5.6.0-unstable-2023-11-19, adopt and rewrite
Date: Sun, 21 Apr 2024 23:02:56 +0000
Message-ID: <297255.c2068244614@nixpkgs.nixlore.dev>
In-Reply-To: <297255@nixpkgs.nixlore.dev>
References: <297255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297255#issuecomment-2068244614
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The ofborg darwin failure mirrors what i got on two x86_64-linux builders:
```
download-ivy:
    [mkdir] Created dir: /private/tmp/nix-build-jedit-5.6.0-unstable-2023-11-19-ivy-deps.drv-0/jEdit-r25703/lib/ivy
      [get] Getting: https://repo1.maven.org/maven2/org/apache/ivy/ivy/2.2.0/ivy-2.2.0.jar
      [get] To: /private/tmp/nix-build-jedit-5.6.0-unstable-2023-11-19-ivy-deps.drv-0/jEdit-r25703/lib/ivy/ivy-2.2.0.jar
init-ivy:
retrieve:
[ivy:retrieve] :: Ivy 2.2.0 - 20100923230623 :: http://ant.apache.org/ivy/ ::
[ivy:retrieve] :: loading settings :: file = /private/tmp/nix-build-jedit-5.6.0-unstable-2023-11-19-ivy-deps.drv-0/jEdit-r25703/ivysettings.xml
[ivy:retrieve] :: resolving dependencies :: org.jedit#jedit;working@nixos-foundation-macstadium-44911507.local
[ivy:retrieve]  confs: [default, master, compile, runtime, test, provided, sources, javadoc, ant-contrib, docbook, fop, launch4j, scripting, default-plugins, appbundler]
[ivy:retrieve]  found org.jedit.plugins#MacOS;1.5 in jedit-plugins
[ivy:retrieve]  found org.jedit.plugins#QuickNotepad;5.0 in jedit-plugins
BUILD FAILED
/private/tmp/nix-build-jedit-5.6.0-unstable-2023-11-19-ivy-deps.drv-0/jEdit-r25703/build.xml:125: impossible to resolve dependencies:
        java.io.FileNotFoundException: /var/empty/.ivy2/cache/resolved-org.jedit-jedit-working@nixos-foundation-macstadium-44911507.local.xml (No such file or directory)
        at java.base/java.io.FileOutputStream.open0(Native Method)
        at java.base/java.io.FileOutputStream.open(FileOutputStream.java:289)
        at java.base/java.io.FileOutputStream.<init>(FileOutputStream.java:230)
        at java.base/java.io.FileOutputStream.<init>(FileOutputStream.java:179)
        at org.apache.ivy.plugins.parser.xml.XmlModuleDescriptorUpdater.update(XmlModuleDescriptorUpdater.java:138)
        at org.apache.ivy.plugins.parser.xml.XmlModuleDescriptorParser.toIvyFile(XmlModuleDescriptorParser.java:153)
        at org.apache.ivy.core.module.descriptor.DefaultModuleDescriptor.toIvyFile(DefaultModuleDescriptor.java:547)
        at org.apache.ivy.core.resolve.ResolveEngine.resolve(ResolveEngine.java:248)
        at org.apache.ivy.core.resolve.ResolveEngine.resolve(ResolveEngine.java:195)
        at org.apache.ivy.Ivy.resolve(Ivy.java:502)
        at org.apache.ivy.ant.IvyResolve.doExecute(IvyResolve.java:244)
        at org.apache.ivy.ant.IvyTask.execute(IvyTask.java:277)
        at org.apache.ivy.ant.IvyPostResolveTask.ensureResolved(IvyPostResolveTask.java:217)
        at org.apache.ivy.ant.IvyPostResolveTask.prepareAndCheck(IvyPostResolveTask.java:164)
        at org.apache.ivy.ant.IvyRetrieve.doExecute(IvyRetrieve.java:57)
        at org.apache.ivy.ant.IvyTask.execute(IvyTask.java:277)
        at org.apache.tools.ant.UnknownElement.execute(UnknownElement.java:299)
        at java.base/jdk.internal.reflect.DirectMethodHandleAccessor.invoke(DirectMethodHandleAccessor.java:103)
        at java.base/java.lang.reflect.Method.invoke(Method.java:580)
        at org.apache.tools.ant.dispatch.DispatchUtils.execute(DispatchUtils.java:99)
        at org.apache.tools.ant.Task.perform(Task.java:350)
        at org.apache.tools.ant.Target.execute(Target.java:449)
        at org.apache.tools.ant.Target.performTasks(Target.java:470)
        at org.apache.tools.ant.Project.executeSortedTargets(Project.java:1401)
        at org.apache.tools.ant.Project.executeTarget(Project.java:1374)
        at org.apache.tools.ant.helper.DefaultExecutor.executeTargets(DefaultExecutor.java:41)
        at org.apache.tools.ant.Project.executeTargets(Project.java:1264)
        at org.apache.tools.ant.Main.runBuild(Main.java:818)
        at org.apache.tools.ant.Main.startAnt(Main.java:223)
        at org.apache.tools.ant.launch.Launcher.run(Launcher.java:284)
        at org.apache.tools.ant.launch.Launcher.main(Launcher.java:101)
```
It seems the FOD is very flaky.
I notice that the builder hostname is a part of the filename at `/var/empty/.ivy2/cache/`, not sure if that is relevant.
Perhaps the FOD fether should retry n times?
