From: "bellackn" <bellackn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] roomarranger: init at 10.0.1
Date: Fri, 28 Feb 2025 11:43:41 +0000
Message-ID: <384740.rc1975274388@nixpkgs.nixlore.dev>
In-Reply-To: <384740.rc1974056155@nixpkgs.nixlore.dev>
References: <384740@nixpkgs.nixlore.dev> <384740.rc1974056155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384740#discussion_r1975274388
X-GitHub-Login: bellackn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/roomarranger/package.nix b/pkgs/by-name/ro/roomarranger/package.nix
> @@ -0,0 +1,90 @@
> [...]
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/lib $out/bin
> +    cp -r rooarr-bin/* $out/lib/
> +
> +    # Remove bundled dynamic libraries
> +    rm -f $out/lib/*.so*

when i do that, the app doesn't start anymore.
```
qt.qpa.plugin: Could not load the Qt platform plugin "wayland" in "" even though it was found.
qt.qpa.plugin: From 6.5.0, xcb-cursor0 or libxcb-cursor0 is needed to load the Qt xcb platform plugin.
qt.qpa.plugin: Could not load the Qt platform plugin "xcb" in "" even though it was found.
This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

Available platform plugins are: wayland, wayland-egl, minimal, minimalegl, vkkhrdisplay, vnc, offscreen, eglfs, linuxfb, xcb.

[1]    41577 IOT instruction (core dumped)  ./result/bin/roomarranger
```

which is weird to me, because the build output clearly states that it finds all these dependencies, e.g. here:
```
    libxcb.so.1 -> found: /nix/store/nnq0lx0z6ncwsdmsn1prgh1d1m3hdp5i-libxcb-1.17.0/lib
```

any idea?
