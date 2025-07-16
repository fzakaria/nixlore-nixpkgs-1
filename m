From: "prehonor" <prehonor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: jetbrains.jdk
Date: Wed, 16 Jul 2025 06:23:44 +0000
Message-ID: <425328.c3077051508@nixpkgs.nixlore.dev>
In-Reply-To: <425328@nixpkgs.nixlore.dev>
References: <425328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425328#issuecomment-3077051508
X-GitHub-Login: prehonor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I also ran into this issue when updating jetbrains.rider. I managed to work around it with an override:
>
> ```
> { config, pkgs, lib, ... }:
> 
> let
>   
>   myAlternateRiderJdk = pkgs.jdk;
> 
>   riderOverridden = pkgs.jetbrains.rider.override {
>     jdk = myAlternateRiderJdk;
>   };
> in
> {
>   # ... my other config
>   environment.systemPackages = with pkgs; [
>     riderOverridden 
>   ];
> }
> ```
>
> Probably some more elegant way to structure that :) But in case it helps someone get unstuck!

**Start Failed**

Internal error

java.lang.Error: Cannot load com.sun.java.swing.plaf.gtk.GTKLookAndFeel
	at java.desktop/javax.swing.UIManager.initializeDefaultLAF(UIManager.java:1409)
	at java.desktop/javax.swing.UIManager.initialize(UIManager.java:1520)
	at java.desktop/javax.swing.UIManager.maybeInitialize(UIManager.java:1486)
	at java.desktop/javax.swing.UIManager.getLookAndFeelDefaults(UIManager.java:1090)
	at java.desktop/javax.swing.plaf.synth.SynthLookAndFeel$AATextListener.propertyChange(SynthLookAndFeel.java:893)
	at java.desktop/java.beans.PropertyChangeSupport.fire(PropertyChangeSupport.java:343)
	at java.desktop/java.beans.PropertyChangeSupport.firePropertyChange(PropertyChangeSupport.java:336)
	at java.desktop/java.awt.Toolkit$DesktopPropertyChangeSupport$1.run(Toolkit.java:2325)
	at java.desktop/java.awt.Toolkit$DesktopPropertyChangeSupport.firePropertyChange(Toolkit.java:2335)
	at java.desktop/java.beans.PropertyChangeSupport.firePropertyChange(PropertyChangeSupport.java:268)
	at java.desktop/java.awt.Toolkit.setDesktopProperty(Toolkit.java:1596)
	at java.desktop/sun.awt.SunToolkit.fireDesktopFontPropertyChanges(SunToolkit.java:1673)
	at java.desktop/sun.awt.SunToolkit.setAAFontSettingsCondition(SunToolkit.java:1718)
	at java.desktop/sun.swing.SwingUtilities2.putAATextInfo(SwingUtilities2.java:173)
	at java.desktop/javax.swing.plaf.metal.MetalLookAndFeel.initComponentDefaults(MetalLookAndFeel.java:1530)
	at com.intellij.ide.ui.laf.IdeaLaf.initComponentDefaults(IdeaLaf.kt:27)
	at java.desktop/javax.swing.plaf.basic.BasicLookAndFeel.getDefaults(BasicLookAndFeel.java:161)
	at java.desktop/javax.swing.plaf.metal.MetalLookAndFeel.getDefaults(MetalLookAndFeel.java:1564)
	at com.intellij.platform.ide.bootstrap.UiKt.initLafAndScale$lambda$1(ui.kt:107)
	at com.intellij.ui.scale.JBUIScale.computeSystemFontData(JBUIScale.kt:133)
	at com.intellij.ui.scale.JBUIScale.getSystemFontData(JBUIScale.kt:428)
	at com.intellij.ui.scale.JBUIScale.computeSystemScaleFactor(JBUIScale.kt:226)
	at com.intellij.ui.scale.JBUIScale$preload$2.invokeSuspend(JBUIScale.kt:59)
	at com.intellij.ui.scale.JBUIScale$preload$2.invoke(JBUIScale.kt)
	at com.intellij.ui.scale.JBUIScale$preload$2.invoke(JBUIScale.kt)
	at kotlinx.coroutines.intrinsics.UndispatchedKt.startUndispatchedOrReturn(Undispatched.kt:62)
	at kotlinx.coroutines.BuildersKt__Builders_commonKt.withContext(Builders.common.kt:163)
	at kotlinx.coroutines.BuildersKt.withContext(Unknown Source)
	at com.intellij.platform.diagnostic.telemetry.impl.TracerKt.span(tracer.kt:56)
	at com.intellij.idea.Main$startApp$2$1$1.span(Main.kt:100)
	at com.intellij.diagnostic.CoroutineTracerShim.span$default(CoroutineTracerShim.kt:31)
	at com.intellij.ui.scale.JBUIScale.preload(JBUIScale.kt:58)
	at com.intellij.platform.ide.bootstrap.UiKt.initLafAndScale(ui.kt:106)
	at com.intellij.platform.ide.bootstrap.UiKt.access$initLafAndScale(ui.kt:1)
	at com.intellij.platform.ide.bootstrap.UiKt$initLafAndScale$1.invokeSuspend(ui.kt)
	at kotlin.coroutines.jvm.internal.BaseContinuationImpl.resumeWith(ContinuationImpl.kt:33)
	at kotlinx.coroutines.DispatchedTask.run(DispatchedTask.kt:104)
	at java.desktop/java.awt.event.InvocationEvent.dispatch(InvocationEvent.java:318)
	at java.desktop/java.awt.EventQueue.dispatchEventImpl(EventQueue.java:773)
	at java.desktop/java.awt.EventQueue$4.run(EventQueue.java:720)
	at java.desktop/java.awt.EventQueue$4.run(EventQueue.java:714)
	at java.base/java.security.AccessController.doPrivileged(AccessController.java:400)
	at java.base/java.security.ProtectionDomain$JavaSecurityAccessImpl.doIntersectionPrivilege(ProtectionDomain.java:87)
	at java.desktop/java.awt.EventQueue.dispatchEvent(EventQueue.java:742)
	at com.intellij.ide.IdeEventQueue.dispatchEvent(IdeEventQueue.kt:270)
	at java.desktop/java.awt.EventDispatchThread.pumpOneEventForFilters(EventDispatchThread.java:203)
	at java.desktop/java.awt.EventDispatchThread.pumpEventsForFilter(EventDispatchThread.java:124)
	at java.desktop/java.awt.EventDispatchThread.pumpEventsForHierarchy(EventDispatchThread.java:113)
	at java.desktop/java.awt.EventDispatchThread.pumpEvents(EventDispatchThread.java:109)
	at java.desktop/java.awt.EventDispatchThread.pumpEvents(EventDispatchThread.java:101)
	at java.desktop/java.awt.EventDispatchThread.run(EventDispatchThread.java:90)

-----
JRE: 21.0.7+6-nixos amd64 (N/A)
/nix/store/jjknlm78gfms2gc6fnjzpb6963yk6v81-openjdk-21.0.7+6/lib/openjdk
java.lang.Error: no ComponentUI class for: javax.swing.JLabel[,0,0,0x0,invalid,alignmentX=0.0,alignmentY=0.0,border=,flags=0,maximumSize=,minimumSize=,preferredSize=,defaultIcon=jar:file:/nix/store/swcrzfyabf4b7jlb6kk2wdj40853vdkj-idea-ultimate-2025.1.3/idea-ultimate/lib/app-client.jar!/images/questionSign.png,disabledIcon=,horizontalAlignment=CENTER,horizontalTextPosition=TRAILING,iconTextGap=4,labelFor=,text=,verticalAlignment=CENTER,verticalTextPosition=CENTER]
	at java.desktop/javax.swing.UIDefaults.getUIError(UIDefaults.java:763)
	at java.desktop/javax.swing.MultiUIDefaults.getUIError(MultiUIDefaults.java:146)
	at java.desktop/javax.swing.UIDefaults.getUI(UIDefaults.java:793)
	at java.desktop/javax.swing.UIManager.getUI(UIManager.java:1069)
	at java.desktop/javax.swing.JLabel.updateUI(JLabel.java:288)
	at java.desktop/javax.swing.JLabel.<init>(JLabel.java:180)
	at java.desktop/javax.swing.JLabel.<init>(JLabel.java:239)
	at com.intellij.platform.ide.bootstrap.StartupErrorReporter.showError(StartupErrorReporter.java:138)
	at com.intellij.platform.ide.bootstrap.StartupErrorReporter.showError(StartupErrorReporter.java:99)
	at com.intellij.idea.Main.mainImpl(Main.kt:86)
	at com.intellij.idea.Main.main(Main.kt:47)
java.lang.Error: no ComponentUI class for: javax.swing.JTextPane[,0,0,0x0,invalid,alignmentX=0.0,alignmentY=0.0,border=,flags=0,maximumSize=,minimumSize=,preferredSize=,caretColor=,disabledTextColor=,editable=true,margin=,selectedTextColor=,selectionColor=,kit=,typeHandlers=]
	at java.desktop/javax.swing.UIDefaults.getUIError(UIDefaults.java:763)
	at java.desktop/javax.swing.MultiUIDefaults.getUIError(MultiUIDefaults.java:146)
	at java.desktop/javax.swing.UIDefaults.getUI(UIDefaults.java:793)
	at java.desktop/javax.swing.UIManager.getUI(UIManager.java:1069)
	at java.desktop/javax.swing.text.JTextComponent.updateUI(JTextComponent.java:348)
	at java.desktop/javax.swing.text.JTextComponent.<init>(JTextComponent.java:322)
	at java.desktop/javax.swing.JEditorPane.<init>(JEditorPane.java:255)
	at java.desktop/javax.swing.JTextPane.<init>(JTextPane.java:100)
	at com.intellij.platform.ide.bootstrap.StartupErrorReporter.prepareMessage(StartupErrorReporter.java:309)
	at com.intellij.platform.ide.bootstrap.StartupErrorReporter.showError(StartupErrorReporter.java:153)
	at com.intellij.platform.ide.bootstrap.StartupErrorReporter.showError(StartupErrorReporter.java:99)
	at com.intellij.idea.Main.mainImpl(Main.kt:86)
	at com.intellij.idea.Main.main(Main.kt:47)

-----
Also, a UI exception occurred in an attempt to show the above message:
java.lang.NullPointerException: Cannot invoke "javax.swing.text.Caret.setDot(int)" because "this.caret" is null
	at java.desktop/javax.swing.text.JTextComponent.setCaretPosition(JTextComponent.java:1687)
	at com.intellij.platform.ide.bootstrap.StartupErrorReporter.prepareMessage(StartupErrorReporter.java:313)
	at com.intellij.platform.ide.bootstrap.StartupErrorReporter.showError(StartupErrorReporter.java:153)
	at com.intellij.platform.ide.bootstrap.StartupErrorReporter.showError(StartupErrorReporter.java:99)
	at com.intellij.idea.Main.mainImpl(Main.kt:86)
	at com.intellij.idea.Main.main(Main.kt:47)
