From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dbeaver-bin: install to `$out/opt`, wrap program, add `.desktop` file
Date: Fri, 17 May 2024 10:03:11 +0000
Message-ID: <312374.r2062887219@nixpkgs.nixlore.dev>
In-Reply-To: <312374@nixpkgs.nixlore.dev>
References: <312374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312374#pullrequestreview-2062887219
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks for fixing the .desktop file, and making it run without the user explicitly installing java, I tested these changes and it works!

Just wondering, how can I test whether a package only runs for me because it picks up some environment variables/packages or if it runs on a pure machine? (for this PR I just removed jdk21 package, but what if I don't know what packages/environment variables influence the package I'm testing?)
I've tried `nix shell .#dbeaver-bin --pure-eval` before this PR, dbeaver only works when I have java installed.
I've also tried `nix shell .#dbeaver-bin --ignore-environment` before and on this PR, dbeaver crashes both times (and it even picks up my _JAVA_OPTIONS environment variable):
Crash log
```
Picked up _JAVA_OPTIONS: -Dawt.useSystemAAFontSettings=lcd
Dbeaver: Cannot open display: 
> Start Eclipse Jobs Mechanism [org.eclipse.core.jobs 3.15.300.v20240404-1323]
> Start Equinox Java Authentication and Authorization Service (JAAS) [org.eclipse.equinox.security 1.4.300.v20240326-2051]
> Start DBeaver Application Standalone [org.jkiss.dbeaver.ui.app.standalone 24.0.4.202405051837]
> Start Eclipse IDE UI Application [org.eclipse.ui.ide.application 1.5.400.v20240321-1245]
> Start Eclipse IDE UI [org.eclipse.ui.ide 3.22.200.v20240404-0709]
> Start DBeaver UI [org.jkiss.dbeaver.ui 5.1.145.202405051837]
> Start Expression Language [org.eclipse.core.expressions 3.9.400.v20240321-1303]
> Start DBeaver Usage Statistics [org.jkiss.dbeaver.ui.statistics 1.0.26.202405051837]
2024-05-17 12:01:03.467 - send collected statistics
> Start DBeaver Desktop Application Core [org.jkiss.dbeaver.core 24.0.4.202405051837]
2024-05-17 12:01:03.499 - DBeaver 24.0.4.202405051837 is starting
2024-05-17 12:01:03.499 - OS: Linux 6.8.6-zen1 (amd64)
2024-05-17 12:01:03.499 - Java version: 17.0.7 by N/A (64bit)
2024-05-17 12:01:03.499 - Install path: '/nix/store/lxbhw14jicd4qq1bdyn38zsp5sdvcf67-dbeaver-bin-24.0.4/opt/dbeaver'
2024-05-17 12:01:03.500 - Instance path: 'file:/home/gep/.local/share/DBeaverData/workspace6/'
2024-05-17 12:01:03.501 - Memory available 66Mb/1024Mb
2024-05-17 12:01:03.508 - Create display
org.eclipse.swt.SWTError: No more handles [gtk_init_check() failed]
        at org.eclipse.swt.SWT.error(SWT.java:4948)
        at org.eclipse.swt.widgets.Display.createDisplay(Display.java:1200)
        at org.eclipse.swt.widgets.Display.create(Display.java:1124)
        at org.eclipse.swt.graphics.Device.<init>(Device.java:167)
        at org.eclipse.swt.widgets.Display.<init>(Display.java:633)
        at org.eclipse.swt.widgets.Display.<init>(Display.java:624)
        at org.eclipse.ui.internal.Workbench.createDisplay(Workbench.java:737)
        at org.eclipse.ui.PlatformUI.createDisplay(PlatformUI.java:185)
        at org.jkiss.dbeaver.ui.app.standalone.DBeaverApplication.getDisplay(DBeaverApplication.java:557)
        at org.jkiss.dbeaver.ui.app.standalone.DBeaverApplication.updateSplashHandler(DBeaverApplication.java:475)
        at org.jkiss.dbeaver.ui.app.standalone.DBeaverApplication.start(DBeaverApplication.java:255)
        at org.eclipse.equinox.internal.app.EclipseAppHandle.run(EclipseAppHandle.java:208)
        at org.eclipse.core.runtime.internal.adaptor.EclipseAppLauncher.runApplication(EclipseAppLauncher.java:143)
        at org.eclipse.core.runtime.internal.adaptor.EclipseAppLauncher.start(EclipseAppLauncher.java:109)
        at org.eclipse.core.runtime.adaptor.EclipseStarter.run(EclipseStarter.java:439)
        at org.eclipse.core.runtime.adaptor.EclipseStarter.run(EclipseStarter.java:271)
        at java.base/jdk.internal.reflect.NativeMethodAccessorImpl.invoke0(Native Method)
        at java.base/jdk.internal.reflect.NativeMethodAccessorImpl.invoke(NativeMethodAccessorImpl.java:77)
        at java.base/jdk.internal.reflect.DelegatingMethodAccessorImpl.invoke(DelegatingMethodAccessorImpl.java:43)
        at java.base/java.lang.reflect.Method.invoke(Method.java:568)
        at org.eclipse.equinox.launcher.Main.invokeFramework(Main.java:679)
        at org.eclipse.equinox.launcher.Main.basicRun(Main.java:616)
        at org.eclipse.equinox.launcher.Main.run(Main.java:1492)
        at org.eclipse.equinox.launcher.Main.main(Main.java:1465)
Error updating splash shell
2024-05-17 12:01:03.516 - Initialize desktop platform...
2024-05-17 12:01:03.614 - BounceCastle bundle found. Use JCE provider BC
> Start Core File Systems [org.eclipse.core.filesystem 1.10.400.v20240321-1303]
> Start Core Resource Management [org.eclipse.core.resources 3.20.200.v20240321-1303]
> Start DBeaver UI Navigator [org.jkiss.dbeaver.ui.navigator 1.0.130.202405051837]
> Start Team Support Core [org.eclipse.team.core 3.10.400.v20240321-1303]
2024-05-17 12:01:03.787 - Initialize base platform...
2024-05-17 12:01:03.809 - Platform initialized (293ms)
> Start DBeaver UI Editors - Base [org.jkiss.dbeaver.ui.editors.base 1.0.130.202405051837]
2024-05-17 12:01:03.833 - Starting instance server at http://localhost:35031
2024-05-17 12:01:03.839 - Run workbench
2024-05-17 12:01:03.839 - Create display

(java:940880): Gdk-CRITICAL **: 12:01:03.839: gdk_threads_set_lock_functions: assertion 'gdk_threads_lock == NULL && gdk_threads_unlock == NULL' failed
2024-05-17 12:01:03.839 - Internal error in workbench lifecycle
org.eclipse.swt.SWTError: No more handles [gtk_init_check() failed]
        at org.eclipse.swt.SWT.error(SWT.java:4948)
        at org.eclipse.swt.widgets.Display.createDisplay(Display.java:1200)
        at org.eclipse.swt.widgets.Display.create(Display.java:1124)
        at org.eclipse.swt.graphics.Device.<init>(Device.java:167)
        at org.eclipse.swt.widgets.Display.<init>(Display.java:633)
        at org.eclipse.swt.widgets.Display.<init>(Display.java:624)
        at org.eclipse.ui.internal.Workbench.createDisplay(Workbench.java:737)
        at org.eclipse.ui.PlatformUI.createDisplay(PlatformUI.java:185)
        at org.jkiss.dbeaver.ui.app.standalone.DBeaverApplication.getDisplay(DBeaverApplication.java:557)
        at org.jkiss.dbeaver.ui.app.standalone.DBeaverApplication.start(DBeaverApplication.java:289)
        at org.eclipse.equinox.internal.app.EclipseAppHandle.run(EclipseAppHandle.java:208)
        at org.eclipse.core.runtime.internal.adaptor.EclipseAppLauncher.runApplication(EclipseAppLauncher.java:143)
        at org.eclipse.core.runtime.internal.adaptor.EclipseAppLauncher.start(EclipseAppLauncher.java:109)
        at org.eclipse.core.runtime.adaptor.EclipseStarter.run(EclipseStarter.java:439)
        at org.eclipse.core.runtime.adaptor.EclipseStarter.run(EclipseStarter.java:271)
        at java.base/jdk.internal.reflect.NativeMethodAccessorImpl.invoke0(Native Method)
        at java.base/jdk.internal.reflect.NativeMethodAccessorImpl.invoke(NativeMethodAccessorImpl.java:77)
        at java.base/jdk.internal.reflect.DelegatingMethodAccessorImpl.invoke(DelegatingMethodAccessorImpl.java:43)
        at java.base/java.lang.reflect.Method.invoke(Method.java:568)
        at org.eclipse.equinox.launcher.Main.invokeFramework(Main.java:679)
        at org.eclipse.equinox.launcher.Main.basicRun(Main.java:616)
        at org.eclipse.equinox.launcher.Main.run(Main.java:1492)
        at org.eclipse.equinox.launcher.Main.main(Main.java:1465)
2024-05-17 12:01:03.840 - DBeaver is stopping
2024-05-17 12:01:03.842 - Stop instance server
2024-05-17 12:01:04.844 - Instance server has been stopped
2024-05-17 12:01:04.855 - DBeaver shutdown completed
2024-05-17 12:01:04.907 - Shutdown desktop platform...
2024-05-17 12:01:04.929 - Platform shutdown completed (22ms)
2024-05-17 12:01:04.930 - send collected statistics
Dbeaver: Cannot open display: 
Dbeaver:
An error has occurred. See the log file
/home/gep/.local/share/DBeaverData/workspace6/.metadata/.log.
```

Reviewed-by: gepbird <gepbird@users.noreply.github.com>
