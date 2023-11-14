From: "mairs8" <mairs8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Android Emulator not working on NixOS unstable
Date: Tue, 14 Nov 2023 20:47:52 +0000
Message-ID: <267176.c1811252116@nixpkgs.nixlore.dev>
In-Reply-To: <267176@nixpkgs.nixlore.dev>
References: <267176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/267176#issuecomment-1811252116
X-GitHub-Login: mairs8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@MikaelFangel so i managed to get an error log by running android studio from the terminal and launching the emulator:

```
CompileCommand: exclude com/intellij/openapi/vfs/impl/FilePartNodeRoot.trieDescend bool exclude = true
2023-11-14 20:46:58,645 [   1196]   WARN - #c.i.u.j.JBCefApp - JCEF runtime library is not a JBR module (Use JBR bundled with the IDE)
2023-11-14 20:46:58,834 [   1385]   WARN - #c.i.e.RunManager - Must be not called before project components initialized
2023-11-14 20:46:59,115 [   1666]   WARN - #com.android.ddmlib - * daemon not running; starting now at tcp:5037
2023-11-14 20:46:59,548 [   2099]   WARN - #com.android.tools.idea.avdmanager.AvdManagerConnection - Unable to determine if Pixel_3a_API_34_extension_level_7_x86_64 is online, assuming it's not
2023-11-14 20:46:59,549 [   2100]   WARN - #com.android.tools.idea.avdmanager.AvdManagerConnection - Unable to determine if Pixel_6_API_34 is online, assuming it's not
2023-11-14 20:46:59,549 [   2100]   WARN - #com.android.tools.idea.avdmanager.AvdManagerConnection - Unable to determine if Pixel_5_API_33 is online, assuming it's not
2023-11-14 20:47:00,226 [   2777]   WARN - #com.android.ddmlib - * daemon started successfully
2023-11-14 20:47:05,675 [   8226]   WARN - #c.i.u.x.Binding - no accessors for com.intellij.ide.util.TipsUsageManager$State
2023-11-14 20:48:09,460 [  72011]   WARN - Emulator: Pixel 5 API 33 - Failed to process .ini file /home/billy/.android/avd/Pixel_5_API_33.avd/quickbootChoice.ini for reading.
2023-11-14 20:48:10,494 [  73045] SEVERE - Emulator: Pixel 5 API 33 - Emulator terminated with exit code 134
java.lang.Throwable: Emulator terminated with exit code 134
	at com.intellij.openapi.diagnostic.Logger.error(Logger.java:202)
	at com.android.tools.idea.avdmanager.EmulatorProcessHandler$ConsoleListener.onTextAvailable(EmulatorProcessHandler.kt:89)
	at jdk.internal.reflect.GeneratedMethodAccessor68.invoke(Unknown Source)
	at java.base/jdk.internal.reflect.DelegatingMethodAccessorImpl.invoke(DelegatingMethodAccessorImpl.java:43)
	at java.base/java.lang.reflect.Method.invoke(Method.java:568)
	at com.intellij.execution.process.ProcessHandler$2.invoke(ProcessHandler.java:248)
	at jdk.proxy2/jdk.proxy2.$Proxy38.onTextAvailable(Unknown Source)
	at com.intellij.execution.process.ProcessHandler.notifyTextAvailable(ProcessHandler.java:222)
	at com.intellij.execution.process.ProcessTerminatedListener.processTerminated(ProcessTerminatedListener.java:54)
	at java.base/jdk.internal.reflect.NativeMethodAccessorImpl.invoke0(Native Method)
	at java.base/jdk.internal.reflect.NativeMethodAccessorImpl.invoke(NativeMethodAccessorImpl.java:77)
	at java.base/jdk.internal.reflect.DelegatingMethodAccessorImpl.invoke(DelegatingMethodAccessorImpl.java:43)
	at java.base/java.lang.reflect.Method.invoke(Method.java:568)
	at com.intellij.execution.process.ProcessHandler$2.invoke(ProcessHandler.java:248)
	at jdk.proxy2/jdk.proxy2.$Proxy38.processTerminated(Unknown Source)
	at com.intellij.execution.process.ProcessHandler.lambda$notifyTerminated$2(ProcessHandler.java:206)
	at com.intellij.execution.process.ProcessHandler$TasksRunner.execute(ProcessHandler.java:281)
	at com.intellij.execution.process.ProcessHandler.notifyTerminated(ProcessHandler.java:189)
	at com.intellij.execution.process.ProcessHandler.notifyProcessTerminated(ProcessHandler.java:185)
	at com.intellij.execution.process.BaseProcessHandler.onOSProcessTerminated(BaseProcessHandler.java:61)
	at com.intellij.execution.process.BaseOSProcessHandler$1.lambda$startNotified$0(BaseOSProcessHandler.java:98)
	at com.intellij.execution.process.ProcessWaitFor.lambda$new$0(ProcessWaitFor.java:45)
	at com.intellij.util.ConcurrencyUtil.runUnderThreadName(ConcurrencyUtil.java:212)
	at com.intellij.execution.process.ProcessWaitFor.lambda$new$1(ProcessWaitFor.java:23)
	at java.base/java.util.concurrent.Executors$RunnableAdapter.call(Executors.java:539)
	at java.base/java.util.concurrent.FutureTask.run(FutureTask.java:264)
	at java.base/java.util.concurrent.ThreadPoolExecutor.runWorker(ThreadPoolExecutor.java:1136)
	at java.base/java.util.concurrent.ThreadPoolExecutor$Worker.run(ThreadPoolExecutor.java:635)
	at java.base/java.util.concurrent.Executors$PrivilegedThreadFactory$1$1.run(Executors.java:702)
	at java.base/java.util.concurrent.Executors$PrivilegedThreadFactory$1$1.run(Executors.java:699)
	at java.base/java.security.AccessController.doPrivileged(AccessController.java:399)
	at java.base/java.util.concurrent.Executors$PrivilegedThreadFactory$1.run(Executors.java:699)
	at java.base/java.lang.Thread.run(Thread.java:833)
2023-11-14 20:48:10,495 [  73046] SEVERE - Emulator: Pixel 5 API 33 - Android Studio Giraffe | 2022.3.1 Patch 1  Build #AI-223.8836.35.2231.10671973
2023-11-14 20:48:10,496 [  73047] SEVERE - Emulator: Pixel 5 API 33 - JDK: 17.0.6; VM: OpenJDK 64-Bit Server VM; Vendor: JetBrains s.r.o.
2023-11-14 20:48:10,496 [  73047] SEVERE - Emulator: Pixel 5 API 33 - OS: Linux
2023-11-14 20:48:10,673 [  73224]   WARN - #c.i.u.x.Binding - no accessors for org.jetbrains.kotlin.idea.projectConfiguration.KotlinNotConfiguredSuppressedModulesState
2023-11-14 20:48:14,109 [  76660] SEVERE - #c.i.o.p.Task - The emulator process for AVD Pixel_5_API_33 has terminated.
java.lang.RuntimeException: The emulator process for AVD Pixel_5_API_33 has terminated.
	at com.android.tools.idea.avdmanager.EmulatorConnectionListener$WaitForEmulatorTask.run(EmulatorConnectionListener.java:92)
	at com.intellij.openapi.application.impl.ApplicationImpl$1.run(ApplicationImpl.java:246)
	at java.base/java.util.concurrent.Executors$RunnableAdapter.call(Executors.java:539)
	at java.base/java.util.concurrent.FutureTask.run(FutureTask.java:264)
	at java.base/java.util.concurrent.ThreadPoolExecutor.runWorker(ThreadPoolExecutor.java:1136)
	at java.base/java.util.concurrent.ThreadPoolExecutor$Worker.run(ThreadPoolExecutor.java:635)
	at java.base/java.util.concurrent.Executors$PrivilegedThreadFactory$1$1.run(Executors.java:702)
	at java.base/java.util.concurrent.Executors$PrivilegedThreadFactory$1$1.run(Executors.java:699)
	at java.base/java.security.AccessController.doPrivileged(AccessController.java:399)
	at java.base/java.util.concurrent.Executors$PrivilegedThreadFactory$1.run(Executors.java:699)
	at java.base/java.lang.Thread.run(Thread.java:833)
2023-11-14 20:48:14,109 [  76660] SEVERE - #c.i.o.p.Task - Android Studio Giraffe | 2022.3.1 Patch 1  Build #AI-223.8836.35.2231.10671973
2023-11-14 20:48:14,109 [  76660] SEVERE - #c.i.o.p.Task - JDK: 17.0.6; VM: OpenJDK 64-Bit Server VM; Vendor: JetBrains s.r.o.
2023-11-14 20:48:14,109 [  76660] SEVERE - #c.i.o.p.Task - OS: Linux
```


Also by going to Android/Sdk/emulator and running `./emulator @Pixel_5_API_33`. It gives me the below output:

`Android/Sdk/emulator/qemu/linux-x86_64/qemu-system-x86_64: error while loading shared libraries: libpulse.so.0: cannot open shared object file: No such file or directory`

Note sure if this second one is a showstopper or not.
