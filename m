From: "NovaViper" <NovaViper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] glfw: 3.3.10 -> 3.4
Date: Sun, 17 Mar 2024 18:14:31 +0000
Message-ID: <293296.c2002562523@nixpkgs.nixlore.dev>
In-Reply-To: <293296@nixpkgs.nixlore.dev>
References: <293296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293296#issuecomment-2002562523
X-GitHub-Login: NovaViper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@getchoo Hey sorry for the delay! I can get Minecraft working using `glfw-wayland-minecraft` (with `prismlauncher-qt5 = prev.prismlauncher-qt5.override { withWaylandGLFW = true; };`) makes the game run in Wayland and it doesn't crash nor flicker (but the `65548: Wayland: The platform does not support setting the cursor position` error appears in the logs whenever I open any of the GUI elements like the inventory). Looks like the minecraft version of `glfw-wayland` that's currently in nixpkgs is actually old and [hasn't had the patch needed to make the cursor position work properly](https://github.com/Admicos/minecraft-wayland/pull/56).

However, when I try to use this PR and override glfw either like this
```
    prismlauncher-qt5 = prev.prismlauncher-qt5.override {
      glfw = inputs.nixpkgs-glfw.legacyPackages.${prev.system}.glfw-wayland;
    };
````
or this
```
     glfw = inputs.nixpkgs-glfw.legacyPackages.${prev.system}.glfw.override {
       waylandSupport = true;
     };
    # use prismlauncher-qt without any additional override
```
The game now crashes with this error
```
[13:09:23] [Render thread/WARN]: Failed to create window: 
net.minecraft.class_1041$class_4716: GLFW error 65548: Wayland: The platform does not support setting the window icon
	at net.minecraft.class_1041.method_4501(class_1041.java:196) ~[client-intermediary.jar:?]
	at org.lwjgl.glfw.GLFWErrorCallbackI.callback(GLFWErrorCallbackI.java:43) ~[lwjgl-glfw-3.3.1.jar:?]
	at org.lwjgl.system.JNI.invokePPV(Native Method) ~[lwjgl-3.3.1.jar:?]
	at org.lwjgl.glfw.GLFW.nglfwSetWindowIcon(GLFW.java:2336) ~[lwjgl-glfw-3.3.1.jar:?]
	at org.lwjgl.glfw.GLFW.glfwSetWindowIcon(GLFW.java:2368) ~[lwjgl-glfw-3.3.1.jar:?]
	at net.minecraft.class_1041.method_4491(class_1041.java:175) ~[client-intermediary.jar:?]
	at net.minecraft.class_310.<init>(class_310.java:492) ~[client-intermediary.jar:?]
	at net.minecraft.client.main.Main.main(Main.java:211) ~[minecraft-1.20.1-client.jar:?]
	at net.fabricmc.loader.impl.game.minecraft.MinecraftGameProvider.launch(MinecraftGameProvider.java:470) ~[fabric-loader-0.15.7.jar:?]
	at net.fabricmc.loader.impl.launch.knot.Knot.launch(Knot.java:74) ~[fabric-loader-0.15.7.jar:?]
	at net.fabricmc.loader.impl.launch.knot.KnotClient.main(KnotClient.java:23) ~[fabric-loader-0.15.7.jar:?]
	at org.prismlauncher.launcher.impl.StandardLauncher.launch(StandardLauncher.java:87) ~[NewLaunch.jar:?]
	at org.prismlauncher.EntryPoint.listen(EntryPoint.java:129) ~[NewLaunch.jar:?]
	at org.prismlauncher.EntryPoint.main(EntryPoint.java:70) ~[NewLaunch.jar:?]
Process exited with code 0.
```
So there's definitely something in the `glfw-wayland-minecraft` package that includes changes that makes the game launch in Wayland properly, I'm just unsure of what exactly though 🤷🏾‍♀️
