From: "aoli-al" <aoli-al@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains-jdk: fix with structured attrs
Date: Mon, 21 Jul 2025 18:10:33 +0000
Message-ID: <425529.c3097890687@nixpkgs.nixlore.dev>
In-Reply-To: <425529@nixpkgs.nixlore.dev>
References: <425529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425529#issuecomment-3097890687
X-GitHub-Login: aoli-al
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got the following stack trace while trying to open idea-community-bin with option `-Dawt.toolkit.name=WLToolkit`:
```
-----
JRE: 21.0.6+6-nixos amd64 (JetBrains s.r.o.)
/nix/store/gl7nsv9a75wzji9g0fd1yc1mbi8pvpln-jetbrains-jdk-jcef-21.0.6-b895.109/lib/openjdk

-----
Also, a UI exception occurred in an attempt to show the above message:
java.lang.NoClassDefFoundError: Could not initialize class sun.awt.wl.WLToolkit
        at java.desktop/sun.awt.PlatformGraphicsInfo.createToolkit(PlatformGraphicsInfo.java:75)
        at java.desktop/java.awt.Toolkit.getDefaultToolkit(Toolkit.java:595)
        at java.desktop/javax.swing.ImageIcon.<init>(ImageIcon.java:213)
        at java.desktop/javax.swing.ImageIcon.<init>(ImageIcon.java:232)
        at com.intellij.platform.ide.bootstrap.StartupErrorReporter.showError(StartupErrorReporter.java:138)
        at com.intellij.platform.ide.bootstrap.StartupErrorReporter.showError(StartupErrorReporter.java:99)
        at com.intellij.idea.Main.mainImpl(Main.kt:86)
        at com.intellij.idea.Main.main(Main.kt:47)
Caused by: java.lang.ExceptionInInitializerError: Exception java.lang.UnsatisfiedLinkError: No such file or directory (libxkbcommon.so) [in thread "DefaultDispatcher-worker-7"]
        at java.desktop/sun.awt.wl.WLKeyboard.initialize(Native Method)
        at java.desktop/sun.awt.wl.WLKeyboard.<init>(WLKeyboard.java:37)
        at java.desktop/sun.awt.wl.WLToolkit.<clinit>(WLToolkit.java:167)
        at java.desktop/sun.awt.PlatformGraphicsInfo.createToolkit(PlatformGraphicsInfo.java:75)
        at java.desktop/java.awt.Toolkit.getDefaultToolkit(Toolkit.java:595)
        at com.intellij.platform.ide.bootstrap.UiKt$initAwtToolkit$2.invokeSuspend(ui.kt:139)
        at com.intellij.platform.ide.bootstrap.UiKt$initAwtToolkit$2.invoke(ui.kt)
        at com.intellij.platform.ide.bootstrap.UiKt$initAwtToolkit$2.invoke(ui.kt)
        at kotlinx.coroutines.intrinsics.UndispatchedKt.startUndispatchedOrReturn(Undispatched.kt:62)
        at kotlinx.coroutines.BuildersKt__Builders_commonKt.withContext(Builders.common.kt:163)
        at kotlinx.coroutines.BuildersKt.withContext(Unknown Source)
        at com.intellij.platform.diagnostic.telemetry.impl.TracerKt.span(tracer.kt:56)
        at com.intellij.platform.diagnostic.telemetry.impl.TracerKt.span$default(tracer.kt:48)
        at com.intellij.platform.ide.bootstrap.UiKt.initAwtToolkit(ui.kt:138)
        at com.intellij.platform.ide.bootstrap.UiKt.access$initAwtToolkit(ui.kt:1)
        at com.intellij.platform.ide.bootstrap.UiKt$scheduleInitAwtToolkit$task$1$1.invokeSuspend(ui.kt:121)
        at kotlin.coroutines.jvm.internal.BaseContinuationImpl.resumeWith(ContinuationImpl.kt:33)
        at kotlinx.coroutines.DispatchedTask.run(DispatchedTask.kt:104)
        at kotlinx.coroutines.scheduling.CoroutineScheduler.runSafely(CoroutineScheduler.kt:608)
        at kotlinx.coroutines.scheduling.CoroutineScheduler$Worker.executeTask(CoroutineScheduler.kt:873)
        at kotlinx.coroutines.scheduling.CoroutineScheduler$Worker.runWorker(CoroutineScheduler.kt:763)
        at kotlinx.coroutines.scheduling.CoroutineScheduler$Worker.run(CoroutineScheduler.kt:750)
```
This can be fixed with the following patch:
```diff
diff --git a/pkgs/development/compilers/jetbrains-jdk/default.nix b/pkgs/development/compilers/jetbrains-jdk/default.nix
index c8ee60822c7d..2729ffdd12ed 100644
--- a/pkgs/development/compilers/jetbrains-jdk/default.nix
+++ b/pkgs/development/compilers/jetbrains-jdk/default.nix
@@ -20,6 +20,7 @@
   libX11,
   libXext,
   libxcb,
+  libxkbcommon,
   nss,
   nspr,
   libdrm,
@@ -141,6 +142,7 @@ jdk.overrideAttrs (oldAttrs: rec {
         libX11
         libXext
         libxcb
+        libxkbcommon
         nss
         nspr
         libdrm

```
