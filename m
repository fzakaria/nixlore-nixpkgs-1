From: "BuyMyMojo" <BuyMyMojo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: prismlauncher: LWJGL fails to locate libGL.so
Date: Mon, 18 Mar 2024 06:17:01 +0000
Message-ID: <267463.c2003008032@nixpkgs.nixlore.dev>
In-Reply-To: <267463@nixpkgs.nixlore.dev>
References: <267463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/267463#issuecomment-2003008032
X-GitHub-Login: BuyMyMojo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry to bring this necro back to life but I am currently getting the same issue.

I've tried a hand full of different java providers
```
openjdk17
jdk17
zulu17
```
and all 3 have the same issue, each install change I re-auto detected java and still causes issues.

minecraft trace:
```
[LWJGL] Platform/architecture mismatch detected for module: org.lwjgl.opengl
	JVM platform:		Linux amd64 17.0.7
		OpenJDK 64-Bit Server VM v17.0.7+7-nixos by Oracle Corporation
	Platform available on classpath:
		linux/x64
[LWJGL] Failed to load a library. Possible solutions:
	a) Install the library or the driver that provides the library.
	b) Ensure that the library is accessible from the system library paths.
[LWJGL] Enable debug mode with -Dorg.lwjgl.util.Debug=true for better diagnostics.
[LWJGL] Enable the SharedLibraryLoader debug mode with -Dorg.lwjgl.util.DebugLoader=true for better diagnostics.
---- Minecraft Crash Report ----
// You're mean.

Time: 2024-03-18 17:12:51
Description: Initializing game

java.lang.UnsatisfiedLinkError: Failed to locate library: libGL.so.1
	at org.lwjgl.system.Library.loadNative(Library.java:346)
	at org.lwjgl.system.Library.loadNative(Library.java:435)
	at org.lwjgl.system.Library.loadNative(Library.java:402)
	at org.lwjgl.opengl.GL.create(GL.java:101)
	at org.lwjgl.opengl.GL.<clinit>(GL.java:85)
	at com.mojang.blaze3d.platform.GLX._initGlfw(SourceFile:64)
	at com.mojang.blaze3d.systems.RenderSystem.initBackendSystem(SourceFile:848)
	at evi.<init>(SourceFile:512)
	at net.minecraft.client.main.Main.main(SourceFile:223)
	at org.prismlauncher.launcher.impl.StandardLauncher.launch(StandardLauncher.java:87)
	at org.prismlauncher.EntryPoint.listen(EntryPoint.java:129)
	at org.prismlauncher.EntryPoint.main(EntryPoint.java:70)


A detailed walkthrough of the error, its code path and all known details is as follows:
---------------------------------------------------------------------------------------

-- Head --
Thread: Render thread
Stacktrace:
	at org.lwjgl.system.Library.loadNative(Library.java:346)
	at org.lwjgl.system.Library.loadNative(Library.java:435)
	at org.lwjgl.system.Library.loadNative(Library.java:402)
	at org.lwjgl.opengl.GL.create(GL.java:101)
	at org.lwjgl.opengl.GL.<clinit>(GL.java:85)
	at com.mojang.blaze3d.platform.GLX._initGlfw(SourceFile:64)
	at com.mojang.blaze3d.systems.RenderSystem.initBackendSystem(SourceFile:848)
	at evi.<init>(SourceFile:512)

-- Initialization --
Details:
	Modules: 
Stacktrace:
	at net.minecraft.client.main.Main.main(SourceFile:223)
	at org.prismlauncher.launcher.impl.StandardLauncher.launch(StandardLauncher.java:87)
	at org.prismlauncher.EntryPoint.listen(EntryPoint.java:129)
	at org.prismlauncher.EntryPoint.main(EntryPoint.java:70)
```
`nix-shell -p nix-info --run "nix-info -m` output:
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.7.9-xanmod1, NixOS, 24.05 (Uakari), 24.05pre598085.c75037bbf909`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
`glxinfo -B` output:
```
name of display: :0
display: :0  screen: 0
direct rendering: Yes
Memory info (GL_NVX_gpu_memory_info):
    Dedicated video memory: 8192 MB
    Total available memory: 8192 MB
    Currently available dedicated video memory: 6238 MB
OpenGL vendor string: NVIDIA Corporation
OpenGL renderer string: NVIDIA GeForce RTX 3070/PCIe/SSE2
OpenGL core profile version string: 4.6.0 NVIDIA 550.40.55
OpenGL core profile shading language version string: 4.60 NVIDIA
OpenGL core profile context flags: (none)
OpenGL core profile profile mask: core profile

OpenGL version string: 4.6.0 NVIDIA 550.40.55
OpenGL shading language version string: 4.60 NVIDIA
OpenGL context flags: (none)
OpenGL profile mask: (none)

OpenGL ES profile version string: OpenGL ES 3.2 NVIDIA 550.40.55
OpenGL ES profile shading language version string: OpenGL ES GLSL ES 3.20
```
