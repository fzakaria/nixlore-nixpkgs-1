From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uchmviewer: init at 8.4
Date: Sat, 18 Jan 2025 01:17:54 +0000
Message-ID: <372943.rc1920919077@nixpkgs.nixlore.dev>
In-Reply-To: <372943.rc1920499015@nixpkgs.nixlore.dev>
References: <372943@nixpkgs.nixlore.dev> <372943.rc1920499015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372943#discussion_r1920919077
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/uc/uchmviewer/package.nix b/pkgs/by-name/uc/uchmviewer/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +  ];
> +
> +  postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
> +    mkdir -p $out/{Applications,bin}
> +    mv $out/uchmviewer.app $out/Applications
> +    ln -s $out/Applications/uchmviewer.app/Contents/MacOS/uchmviewer $out/bin/uchmviewer
> +  '';
> +

I don't think we can use `versionCheckHook` here:

```
$ /nix/store/6zl1lbisxvcjjkwv3q0n8wa5srf79sl1-uchmviewer-8.4/bin/uchmviewer --version
qt.qpa.xcb: could not connect to display 
qt.qpa.plugin: From 6.5.0, xcb-cursor0 or libxcb-cursor0 is needed to load the Qt xcb platform plugin.
qt.qpa.plugin: Could not load the Qt platform plugin "xcb" in "" even though it was found.
This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

Available platform plugins are: offscreen, xcb, vnc, vkkhrdisplay, minimal, eglfs, minimalegl, linuxfb, wayland, wayland-egl.

zsh: abort (core dumped)  /nix/store/6zl1lbisxvcjjkwv3q0n8wa5srf79sl1-uchmviewer-8.4/bin/uchmviewer
```

```
$ QT_QPA_PLATFORM=offscreen /nix/store/6zl1lbisxvcjjkwv3q0n8wa5srf79sl1-uchmviewer-8.4/bin/uchmviewer --version

(uchmviewer:1578257): Gtk-WARNING **: 09:15:18.357: cannot open display: 
```
