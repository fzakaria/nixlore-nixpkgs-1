From: "Kiyotoko" <Kiyotoko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: JavaFX can not find glassgtk3
Date: Thu, 29 Aug 2024 11:44:51 +0000
Message-ID: <338165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338165
X-GitHub-Login: Kiyotoko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The JavaFX application can not find the glassgtk3 library.

### Steps To Reproduce
Steps to reproduce the behavior:
1. `git clone https://github.com/Kiyotoko/dionysius.git`
2. `mvn compile exec:java`

### Expected behavior
The JavaFX application should find the library, as it is located at exect the location it is searching for. For more, look at [Additional context](#Additional-context).

### Stacktrace
```java
Loading library prism_es2 from resource failed: java.lang.UnsatisfiedLinkError: /home/karlz/.openjfx/cache/19+11/amd64/libprism_es2.so: libXxf86vm.so.1: cannot open shared object file: No such file or directory
java.lang.UnsatisfiedLinkError: /home/MyUserName/.openjfx/cache/19+11/amd64/libprism_es2.so: libXxf86vm.so.1: cannot open shared object file: No such file or directory
        at java.base/jdk.internal.loader.NativeLibraries.load(Native Method)
        at java.base/jdk.internal.loader.NativeLibraries$NativeLibraryImpl.open(NativeLibraries.java:331)
        at java.base/jdk.internal.loader.NativeLibraries.loadLibrary(NativeLibraries.java:197)
        at java.base/jdk.internal.loader.NativeLibraries.loadLibrary(NativeLibraries.java:139)
        at java.base/java.lang.ClassLoader.loadLibrary(ClassLoader.java:2418)
        at java.base/java.lang.Runtime.load0(Runtime.java:852)
        at java.base/java.lang.System.load(System.java:2025)
        at com.sun.glass.utils.NativeLibLoader.installLibraryFromResource(NativeLibLoader.java:217)
        at com.sun.glass.utils.NativeLibLoader.loadLibraryFromResource(NativeLibLoader.java:197)
        at com.sun.glass.utils.NativeLibLoader.loadLibraryInternal(NativeLibLoader.java:138)
        at com.sun.glass.utils.NativeLibLoader.loadLibrary(NativeLibLoader.java:54)
        at com.sun.prism.es2.ES2Pipeline.lambda$static$0(ES2Pipeline.java:63)
        at java.base/java.security.AccessController.doPrivileged(AccessController.java:319)
        at com.sun.prism.es2.ES2Pipeline.<clinit>(ES2Pipeline.java:52)
        at java.base/java.lang.Class.forName0(Native Method)
        at java.base/java.lang.Class.forName(Class.java:421)
        at java.base/java.lang.Class.forName(Class.java:412)
        at com.sun.prism.GraphicsPipeline.createPipeline(GraphicsPipeline.java:218)
        at com.sun.javafx.tk.quantum.QuantumRenderer$PipelineRunnable.init(QuantumRenderer.java:92)
        at com.sun.javafx.tk.quantum.QuantumRenderer$PipelineRunnable.run(QuantumRenderer.java:125)
        at java.base/java.lang.Thread.run(Thread.java:1583)
Loading library glassgtk3 from resource failed: java.lang.UnsatisfiedLinkError: /home/MyUserName/.openjfx/cache/19+11/amd64/libglassgtk3.so: libgthread-2.0.so.0: cannot open shared object file: No such file or directory
java.lang.UnsatisfiedLinkError: /home/MyUserName/.openjfx/cache/19+11/amd64/libglassgtk3.so: libgthread-2.0.so.0: cannot open shared object file: No such file or directory
        at java.base/jdk.internal.loader.NativeLibraries.load(Native Method)
        at java.base/jdk.internal.loader.NativeLibraries$NativeLibraryImpl.open(NativeLibraries.java:331)
        at java.base/jdk.internal.loader.NativeLibraries.loadLibrary(NativeLibraries.java:197)
        at java.base/jdk.internal.loader.NativeLibraries.loadLibrary(NativeLibraries.java:139)
        at java.base/java.lang.ClassLoader.loadLibrary(ClassLoader.java:2418)
        at java.base/java.lang.Runtime.load0(Runtime.java:852)
        at java.base/java.lang.System.load(System.java:2025)
        at com.sun.glass.utils.NativeLibLoader.installLibraryFromResource(NativeLibLoader.java:217)
        at com.sun.glass.utils.NativeLibLoader.loadLibraryFromResource(NativeLibLoader.java:197)
        at com.sun.glass.utils.NativeLibLoader.loadLibraryInternal(NativeLibLoader.java:138)
        at com.sun.glass.utils.NativeLibLoader.loadLibrary(NativeLibLoader.java:54)
        at com.sun.glass.ui.gtk.GtkApplication.lambda$new$6(GtkApplication.java:221)
        at java.base/java.security.AccessController.doPrivileged(AccessController.java:319)
        at com.sun.glass.ui.gtk.GtkApplication.<init>(GtkApplication.java:200)
        at com.sun.glass.ui.gtk.GtkPlatformFactory.createApplication(GtkPlatformFactory.java:41)
        at com.sun.glass.ui.Application.run(Application.java:146)
        at com.sun.javafx.tk.quantum.QuantumToolkit.startup(QuantumToolkit.java:290)
        at com.sun.javafx.application.PlatformImpl.startup(PlatformImpl.java:293)
        at com.sun.javafx.application.PlatformImpl.startup(PlatformImpl.java:163)
        at com.sun.javafx.application.LauncherImpl.startToolkit(LauncherImpl.java:659)
        at com.sun.javafx.application.LauncherImpl.launchApplication1(LauncherImpl.java:679)
        at com.sun.javafx.application.LauncherImpl.lambda$launchApplication$2(LauncherImpl.java:196)
        at java.base/java.lang.Thread.run(Thread.java:1583)
[WARNING] 
java.lang.RuntimeException: java.lang.UnsatisfiedLinkError: no glassgtk3 in java.library.path: /usr/java/packages/lib:/usr/lib64:/lib64:/lib:/usr/lib
    at com.sun.javafx.tk.quantum.QuantumToolkit.startup (QuantumToolkit.java:300)
    at com.sun.javafx.application.PlatformImpl.startup (PlatformImpl.java:293)
    at com.sun.javafx.application.PlatformImpl.startup (PlatformImpl.java:163)
    at com.sun.javafx.application.LauncherImpl.startToolkit (LauncherImpl.java:659)
    at com.sun.javafx.application.LauncherImpl.launchApplication1 (LauncherImpl.java:679)
    at com.sun.javafx.application.LauncherImpl.lambda$launchApplication$2 (LauncherImpl.java:196)
    at java.lang.Thread.run (Thread.java:1583)
Caused by: java.lang.UnsatisfiedLinkError: no glassgtk3 in java.library.path: /usr/java/packages/lib:/usr/lib64:/lib64:/lib:/usr/lib
    at java.lang.ClassLoader.loadLibrary (ClassLoader.java:2458)
    at java.lang.Runtime.loadLibrary0 (Runtime.java:916)
    at java.lang.System.loadLibrary (System.java:2063)
    at com.sun.glass.utils.NativeLibLoader.loadLibraryInternal (NativeLibLoader.java:166)
    at com.sun.glass.utils.NativeLibLoader.loadLibrary (NativeLibLoader.java:54)
    at com.sun.glass.ui.gtk.GtkApplication.lambda$new$6 (GtkApplication.java:221)
    at java.security.AccessController.doPrivileged (AccessController.java:319)
    at com.sun.glass.ui.gtk.GtkApplication.<init> (GtkApplication.java:200)
    at com.sun.glass.ui.gtk.GtkPlatformFactory.createApplication (GtkPlatformFactory.java:41)
    at com.sun.glass.ui.Application.run (Application.java:146)
    at com.sun.javafx.tk.quantum.QuantumToolkit.startup (QuantumToolkit.java:290)
    at com.sun.javafx.application.PlatformImpl.startup (PlatformImpl.java:293)
    at com.sun.javafx.application.PlatformImpl.startup (PlatformImpl.java:163)
    at com.sun.javafx.application.LauncherImpl.startToolkit (LauncherImpl.java:659)
    at com.sun.javafx.application.LauncherImpl.launchApplication1 (LauncherImpl.java:679)
    at com.sun.javafx.application.LauncherImpl.lambda$launchApplication$2 (LauncherImpl.java:196)
    at java.lang.Thread.run (Thread.java:1583)
```
### Additional context
Add any other context about the problem here.

I have the following nix packages installed:
```nix
maven
openjdk
javaPackages.openjfx11
gtk3
libGL
```
If I run the folliwing commands,
```
cd /home/MyUserName/.openjfx
tree
```
I get the following output:
```
.
└── cache
    └── 19+11
        └── amd64
            ├── libglassgtk3.so
            ├── libglass.so
            ├── libprism_es2.so
            └── libprism_sw.so
```
I already tried to use the oracle and jetbrains jdks, as described in #50418, however it did not change anything,

If this does matter, I have a separate home partition.

### Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.47, NixOS, 24.11 (Vicuna), 24.11.20240821.c374d94`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - nixpkgs: `/nix/store/j8pbrsb3nybdap3hhg9kw0ffqd4rlbx6-source`

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/338165
