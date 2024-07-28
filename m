From: "TheAwesome98-Real" <TheAwesome98-Real@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: prismlauncher: 1.20.5+ of minecraft (java 21) cannot locate libpipewire-0.3.so.0 (openal)
Date: Sun, 28 Jul 2024 16:58:07 +0000
Message-ID: <330154.c2254580255@nixpkgs.nixlore.dev>
In-Reply-To: <330154@nixpkgs.nixlore.dev>
References: <330154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330154#issuecomment-2254580255
X-GitHub-Login: TheAwesome98-Real
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> go to instance settings>workarounds and check "Use system installation of OpenAL."

when i try this, i get this stack trace:

long stack trace
```
java.lang.UnsatisfiedLinkError: Failed to dynamically load library: /nix/store/8dv3xrdxc29f8isssp31ac2g9dbr1xc6-openal-soft-1.23.1/lib/libopenal.so(error = null)
	at org.lwjgl.system.linux.LinuxLibrary.loadLibrary(LinuxLibrary.java:33)
	at org.lwjgl.system.linux.LinuxLibrary.<init>(LinuxLibrary.java:20)
	at org.lwjgl.system.APIUtil.apiCreateLibrary(APIUtil.java:128)
	at org.lwjgl.system.Library.loadNative(Library.java:251)
	at org.lwjgl.system.Library.loadNative(Library.java:236)
	at org.lwjgl.openal.ALC.create(ALC.java:119)
	at org.lwjgl.openal.ALC.create(ALC.java:76)
	at org.lwjgl.openal.ALC.<clinit>(ALC.java:55)
	at org.lwjgl.openal.ALC10.nalcIsExtensionPresent(ALC10.java:256)
	at org.lwjgl.openal.ALC10.alcIsExtensionPresent(ALC10.java:292)
	at net.minecraft.class_4225.method_38500(class_4225.java:258)
	at net.minecraft.class_4225.<init>(class_4225.java:150)
	at net.minecraft.class_1140.<init>(class_1140.java:65)
	at net.minecraft.class_1144.<init>(class_1144.java:64)
	at net.minecraft.class_310.<init>(class_310.java:550)
	at net.minecraft.client.main.Main.main(Main.java:239)
	at java.base/jdk.internal.reflect.DirectMethodHandleAccessor.invoke(DirectMethodHandleAccessor.java:103)
	at java.base/java.lang.reflect.Method.invoke(Method.java:580)
	at org.quiltmc.loader.impl.game.minecraft.MinecraftGameProvider.launch(MinecraftGameProvider.java:557)
	at org.quiltmc.loader.impl.launch.knot.Knot.launch(Knot.java:84)
	at org.quiltmc.loader.impl.launch.knot.KnotClient.main(KnotClient.java:28)
	at org.prismlauncher.launcher.impl.StandardLauncher.launch(StandardLauncher.java:100)
	at org.prismlauncher.EntryPoint.listen(EntryPoint.java:129)
	at org.prismlauncher.EntryPoint.main(EntryPoint.java:70)
```
but the file exists:
```console
[lily@dawn:~]$ stat /nix/store/8dv3xrdxc29f8isssp31ac2g9dbr1xc6-openal-soft-1.23.1/lib/libopenal.so
  File: /nix/store/8dv3xrdxc29f8isssp31ac2g9dbr1xc6-openal-soft-1.23.1/lib/libopenal.so -> libopenal.so.1
  Size: 14        	Blocks: 0          IO Block: 4096   symbolic link
Device: 8,19	Inode: 19146647    Links: 1
Access: (0777/lrwxrwxrwx)  Uid: (    0/    root)   Gid: (    0/    root)
Access: 2024-07-19 18:26:06.339979133 +0100
Modify: 1970-01-01 01:00:01.000000000 +0100
Change: 2024-07-19 18:25:14.426174926 +0100
 Birth: 2024-07-19 18:25:12.585217366 +0100
```
and i'm not sure what else would cause that error (or how to find out more information on why it failed to load)
