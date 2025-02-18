From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocelot-desktop: init at 1.13.1
Date: Tue, 18 Feb 2025 22:21:15 +0000
Message-ID: <374463.c2667052976@nixpkgs.nixlore.dev>
In-Reply-To: <374463@nixpkgs.nixlore.dev>
References: <374463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374463#issuecomment-2667052976
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

lwjgl.dylib bundled with the jar is missing arm64 for aarch64-darwin:
```log
2025-02-18 23:18:06.419 java[27591:7675198] +[IMKClient subclass]: chose IMKClient_Modern
2025-02-18 23:18:06.419 java[27591:7675198] +[IMKInputSession subclass]: chose IMKInputSession_Modern
Exception in thread "main" java.lang.UnsatisfiedLinkError: /Users/niklaskorz/.local/lib/ocelot/liblwjgl.dylib: dlopen(/Users/niklaskorz/.local/lib/ocelot/liblwjgl.dylib, 0x0001): tried: '/Users/niklaskorz/.local/lib/ocelot/liblwjgl.dylib' (fat file, but missing compatible architecture (have 'x86_64', need 'arm64e' or 'arm64')), '/System/Volumes/Preboot/Cryptexes/OS/Users/niklaskorz/.local/lib/ocelot/liblwjgl.dylib' (no such file), '/Users/niklaskorz/.local/lib/ocelot/liblwjgl.dylib' (fat file, but missing compatible architecture (have 'x86_64', need 'arm64e' or 'arm64'))
	at java.base/jdk.internal.loader.NativeLibraries.load(Native Method)
	at java.base/jdk.internal.loader.NativeLibraries$NativeLibraryImpl.open(NativeLibraries.java:331)
	at java.base/jdk.internal.loader.NativeLibraries.loadLibrary(NativeLibraries.java:197)
	at java.base/jdk.internal.loader.NativeLibraries.loadLibrary(NativeLibraries.java:139)
	at java.base/java.lang.ClassLoader.loadLibrary(ClassLoader.java:2418)
	at java.base/java.lang.Runtime.load0(Runtime.java:852)
	at java.base/java.lang.System.load(System.java:2025)
	at org.lwjgl.Sys$1.run(Sys.java:70)
	at java.base/java.security.AccessController.doPrivileged(AccessController.java:319)
	at org.lwjgl.Sys.doLoadLibrary(Sys.java:66)
	at org.lwjgl.Sys.loadLibrary(Sys.java:96)
	at org.lwjgl.Sys.<clinit>(Sys.java:117)
	at org.lwjgl.opengl.Display.<clinit>(Display.java:135)
	at ocelot.desktop.ui.UiHandler$.fullScreen_$eq(UiHandler.scala:113)
	at ocelot.desktop.ui.UiHandler$.init(UiHandler.scala:195)
	at ocelot.desktop.OcelotDesktop$.mainInner(OcelotDesktop.scala:120)
	at ocelot.desktop.OcelotDesktop$.main(OcelotDesktop.scala:209)
	at ocelot.desktop.OcelotDesktop.main(OcelotDesktop.scala)
```
