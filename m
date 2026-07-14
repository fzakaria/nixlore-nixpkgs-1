From: "MOHENOO" <MOHENOO@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: plex-desktop: Unable to utilize hardware acceleration for decoding
Date: Tue, 14 Jul 2026 15:34:14 +0000
Message-ID: <379807.c4971004852@nixpkgs.nixlore.dev>
In-Reply-To: <379807@nixpkgs.nixlore.dev>
References: <379807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/379807#issuecomment-4971004852
X-GitHub-Login: MOHENOO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When running applications under Hyprland using native Wayland, hardware-accelerated video decoding does not work. However, if the application is forced to run through XWayland, hardware acceleration works correctly.

For example, the following configuration enables hardware acceleration:

```nix
plex-desktop.override {
  extraEnv = {
    WAYLAND_DISPLAY = "";
  };
}
```

If the application runs under Wayland (without overriding WAYLAND_DISPLAY), it produces the following warning:

```text
libEGL warning: egl: failed to create dri2 screen
```

In this case, hardware acceleration is not available.
