From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] swt: 4.5 -> 4.33 & more
Date: Sun, 13 Oct 2024 18:03:29 +0000
Message-ID: <347022.c2409070011@nixpkgs.nixlore.dev>
In-Reply-To: <347022@nixpkgs.nixlore.dev>
References: <347022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347022#issuecomment-2409070011
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was trying to use this to make DataExplorer work (its bundled SWT is broken, same error as https://github.com/NixOS/nixpkgs/issues/340048), and it looks like there are some additional resource files that must be copied to the JAR to make everything work correctly. It fails to start with:
```
Exception in thread "main" java.lang.ExceptionInInitializerError
Caused by: java.lang.NullPointerException
	at java.base/java.io.Reader.<init>(Reader.java:168)
	at java.base/java.io.InputStreamReader.<init>(InputStreamReader.java:76)
	at org.eclipse.swt.graphics.Device.lambda$overrideThemeValues$0(Device.java:763)
	at org.eclipse.swt.graphics.Device.overrideThemeValues(Device.java:778)
	at org.eclipse.swt.graphics.Device.init(Device.java:737)
	at org.eclipse.swt.widgets.Display.init(Display.java:3476)
	at org.eclipse.swt.graphics.Device.<init>(Device.java:168)
	at org.eclipse.swt.widgets.Display.<init>(Display.java:633)
	at org.eclipse.swt.widgets.Display.<init>(Display.java:624)
	at org.eclipse.swt.widgets.Display.getDefault(Display.java:2393)
	at gde.GDE.<clinit>(GDE.java:453)
```
This happens because it tries to load `/org/eclipse/swt/internal/gtk/swt_functional_gtk_3_20.css`, which is missing from the JAR. There are also `.properties` translation files that are missing.

I added this command to `postBuild` and then it worked correctly:
```
find org/ -not -name '*.java' -not -name '*.html' -type f -exec cp {} out/{} \;
```
