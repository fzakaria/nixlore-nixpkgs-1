From: "paumr" <paumr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Runtime Error: archi
Date: Fri, 20 Sep 2024 13:46:00 +0000
Message-ID: <343272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343272
X-GitHub-Login: paumr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
While investigating the failing test in https://github.com/NixOS/nixpkgs/pull/342229
I noticed that Archi crashes while starting up - if built against the current master.

Bisecting nixpkgs showed that dbd9745e11c65cb89fa81b0181b322cd5683f4cb broke the package. (which was introduced in https://github.com/NixOS/nixpkgs/pull/322599 ).

### Steps To Reproduce
Reverting the following commits fixes the package:
- dbd9745e11c65cb89fa81b0181b322cd5683f4cb
- 77f5a747f44917e040a1bd0dfbde5c1a01e17410
- 2163a45ca7d635b42241de7ed49dfccd2492222c

### Error message
```
WARNING: Using incubator modules: jdk.incubator.vector
SLF4J(W): No SLF4J providers were found.
SLF4J(W): Defaulting to no-operation (NOP) logger implementation
SLF4J(W): See https://www.slf4j.org/codes.html#noProviders for further details.
SWT OS.java Error: Failed to load swt-pi3, loading swt-pi4 as fallback.
Archi:
An error has occurred. See the log file
/home/<user>/.archi/.metadata/.log.
```
```
 > ~ cat /home/<user>/.archi/.metadata/.log
!SESSION 2024-09-20 15:07:47.226 -----------------------------------------------
eclipse.buildId=unknown
java.version=21.0.3
java.vendor=N/A
BootLoader constants: OS=linux, ARCH=x86_64, WS=gtk, NL=en_US
Framework arguments:  -cleanConfig -eclipse.keyring @user.home/.archi/secure_storage
Command-line arguments:  -os linux -ws gtk -arch x86_64 -cleanConfig -eclipse.keyring @user.home/.archi/secure_storage

!ENTRY org.eclipse.osgi 4 0 2024-09-20 15:07:49.819
!MESSAGE Application error
!STACK 1
java.lang.UnsatisfiedLinkError: Could not load SWT library. Reasons:
	no swt-pi4-gtk-4960r6 in java.library.path: /nix/store/kpb4y0h9pw4r7dg91dnq3rqi0j2ddwsr-webkitgtk-2.44.3+abi=4.0/lib:/usr/java/packages/lib:/usr/lib64:/lib64:/lib:/usr/lib
	no swt-pi4-gtk in java.library.path: /nix/store/kpb4y0h9pw4r7dg91dnq3rqi0j2ddwsr-webkitgtk-2.44.3+abi=4.0/lib:/usr/java/packages/lib:/usr/lib64:/lib64:/lib:/usr/lib
	no swt-pi4 in java.library.path: /nix/store/kpb4y0h9pw4r7dg91dnq3rqi0j2ddwsr-webkitgtk-2.44.3+abi=4.0/lib:/usr/java/packages/lib:/usr/lib64:/lib64:/lib:/usr/lib
	Can't load library: /home/<user>/.swt/lib/linux/x86_64/libswt-pi4-gtk-4960r6.so
	Can't load library: /home/<user>/.swt/lib/linux/x86_64/libswt-pi4-gtk.so
	Can't load library: /home/<user>/.swt/lib/linux/x86_64/libswt-pi4.so

	at org.eclipse.swt.internal.Library.loadLibrary(Library.java:346)
	at org.eclipse.swt.internal.Library.loadLibrary(Library.java:255)
	at org.eclipse.swt.internal.gtk.OS.<clinit>(OS.java:97)
	at org.eclipse.swt.internal.Converter.wcsToMbcs(Converter.java:209)
	at org.eclipse.swt.internal.Converter.wcsToMbcs(Converter.java:155)
	at org.eclipse.swt.widgets.Display.<clinit>(Display.java:169)
	at org.eclipse.ui.internal.Workbench.createDisplay(Workbench.java:725)
	at org.eclipse.ui.PlatformUI.createDisplay(PlatformUI.java:183)
	at com.archimatetool.editor.Application.start(Application.java:63)
	at org.eclipse.equinox.internal.app.EclipseAppHandle.run(EclipseAppHandle.java:203)
	at org.eclipse.core.runtime.internal.adaptor.EclipseAppLauncher.runApplication(EclipseAppLauncher.java:136)
	at org.eclipse.core.runtime.internal.adaptor.EclipseAppLauncher.start(EclipseAppLauncher.java:104)
	at org.eclipse.core.runtime.adaptor.EclipseStarter.run(EclipseStarter.java:402)
	at org.eclipse.core.runtime.adaptor.EclipseStarter.run(EclipseStarter.java:255)
	at java.base/jdk.internal.reflect.DirectMethodHandleAccessor.invoke(DirectMethodHandleAccessor.java:103)
	at java.base/java.lang.reflect.Method.invoke(Method.java:580)
	at org.eclipse.equinox.launcher.Main.invokeFramework(Main.java:659)
	at org.eclipse.equinox.launcher.Main.basicRun(Main.java:596)
	at org.eclipse.equinox.launcher.Main.run(Main.java:1467)
	at org.eclipse.equinox.launcher.Main.main(Main.java:1440)
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/343272
