From: "rszyma" <rszyma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [egl, nvidia] `osu-lazer` returns `libEGL warning: egl: failed to create dri2 screen`
Date: Sat, 15 Nov 2025 21:58:42 +0000
Message-ID: <372135.c3536948994@nixpkgs.nixlore.dev>
In-Reply-To: <372135@nixpkgs.nixlore.dev>
References: <372135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/372135#issuecomment-3536948994
X-GitHub-Login: rszyma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Wild guess, but osu-lazer-bin uses bwrap, maybe driver paths not something not being bind-mounted correctly somehow?

It turns out that was a correct guess.

After selecting nvidia driver, egl tries to access `/etc/egl/egl_external_platform.d`, which is present on my system, but it's not found when running via bwrap (which `appimagetools.wrapType2` uses underneath).

`strace -f` on working osu-lazer (no wrapType2):

```
[pid 672561] openat(AT_FDCWD, "/run/opengl-driver/share/glvnd/egl_vendor.d/10_nvidia.json", O_RDONLY) = 166
[pid 672561] openat(AT_FDCWD, "/nix/store/wksgf5243xiwb3rkbd2hzacg0hzwa3s6-nvidia-x11-580.95.05-6.17.7/lib/libEGL_nvidia.so.0", O_RDONLY|O_CLOEXEC) = 166
[pid 672561] openat(AT_FDCWD, "/etc/egl/egl_external_platform.d", O_RDONLY|O_NONBLOCK|O_CLOEXEC|O_DIRECTORY) = 166
[pid 672561] stat("/etc/egl/egl_external_platform.d/10_nvidia_wayland.json", {st_mode=S_IFREG|0444, st_size=178, ...}) = 0
[pid 672561] openat(AT_FDCWD, "/etc/egl/egl_external_platform.d/10_nvidia_wayland.json", O_RDONLY) = 166
[pid 672561] openat(AT_FDCWD, "/nix/store/wksgf5243xiwb3rkbd2hzacg0hzwa3s6-nvidia-x11-580.95.05-6.17.7/lib/libnvidia-egl-wayland.so.1", O_RDONLY|O_CLOEXEC) = 166
```

`strace -f` on broken osu-lazer-bin (wrapType2):

```
[pid 648216] openat(AT_FDCWD, "/run/opengl-driver/share/glvnd/egl_vendor.d/10_nvidia.json", O_RDONLY) = 197
[pid 648216] openat(AT_FDCWD, "/nix/store/wksgf5243xiwb3rkbd2hzacg0hzwa3s6-nvidia-x11-580.95.05-6.17.7/lib/libEGL_nvidia.so.0", O_RDONLY|O_CLOEXEC) = 197
[pid 648216] openat(AT_FDCWD, "/etc/egl/egl_external_platform.d", O_RDONLY|O_NONBLOCK|O_CLOEXEC|O_DIRECTORY) = -1 ENOENT (No such file or directory)
[pid 648216] openat(AT_FDCWD, "/usr/share/egl/egl_external_platform.d", O_RDONLY|O_NONBLOCK|O_CLOEXEC|O_DIRECTORY) = -1 ENOENT (No such file or directory)
```
