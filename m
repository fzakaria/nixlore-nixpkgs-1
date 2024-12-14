From: "Liamolucko" <Liamolucko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] muvm: init from krun as 0.2.0
Date: Sat, 14 Dec 2024 02:27:46 +0000
Message-ID: <347792.c2542675802@nixpkgs.nixlore.dev>
In-Reply-To: <347792@nixpkgs.nixlore.dev>
References: <347792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347792#issuecomment-2542675802
X-GitHub-Login: Liamolucko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It builds fine for me but I get this error when running it (on Asahi Linux):
>
> ```
> ❯ muvm bash
> thread 'gpu worker' panicked at src/devices/src/virtio/gpu/virtio_gpu.rs:240:14:
> Rutabaga initialization failed!: ComponentError(-1)
> note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
> Error: No such file or directory (os error 2)
> ```
I was able to fix that by using a version of `virglrenderer` with DRM native context enabled:
```nix
virglrenderer = prev.virglrenderer.overrideAttrs (old: {
  src = final.fetchurl {
    url = "https://gitlab.freedesktop.org/asahi/virglrenderer/-/archive/asahi-20241205.2/virglrenderer-asahi-20241205.2.tar.bz2";
    hash = "sha256-mESFaB//RThS5Uts8dCRExfxT5DQ+QQgTDWBoQppU7U=";
  };
  mesonFlags = old.mesonFlags ++ [ (final.lib.mesonOption "drm-renderers" "asahi-experimental") ];
});
```
From there, there were some X11 permissions issues; `xhost +SI:localuser:<username>` works around them, but I'm not sure what Fedora Asahi Remix does to make it work seamlessly.

But after doing that, `PATH="$(realpath /run/current-system/sw/bin):$PATH" muvm xeyes` works! Still no GPU acceleration without https://github.com/AsahiLinux/muvm/pull/38 though (and adding that patch doesn't seem to be enough to fix it either).
