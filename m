From: "lnk3" <lnk3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wifiman: init at 1.2.8
Date: Sun, 10 May 2026 10:27:11 +0000
Message-ID: <371556.c4415055310@nixpkgs.nixlore.dev>
In-Reply-To: <371556@nixpkgs.nixlore.dev>
References: <371556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371556#issuecomment-4415055310
X-GitHub-Login: lnk3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. So all files in `/var/lib/wifiman` are owned by root. And the process is started with sudo. I'm not sure about that `permission denied`.
```bash
$ find /var/lib/wifiman/ -printf '%u:%g %p\n' | cut -d' ' -f1 | sort -u
root:root
```
2. I tried seeing the failed lookups (ENOENT) on the client, while filtering out some stuff and got:
```bash
$ strace -e trace=stat,readlink,openat ./result/bin/wifiman-desktop 2>&1   | grep ENOENT | grep -vE '/nix/store' | grep -vE "/(proc|run|sys)" | grep -vE "(icons|nvidia|pixmaps)"
openat(AT_FDCWD, "/nix/var/nix/profiles/default/share/glib-2.0/schemas/gschemas.compiled", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/etc/profiles/per-user/user/share/glib-2.0/schemas/gschemas.compiled", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/home/user/.local/state/nix/profile/share/glib-2.0/schemas/gschemas.compiled", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/profile/share/glib-2.0/schemas/gschemas.compiled", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/home/user/.nix-profile/share/glib-2.0/schemas/gschemas.compiled", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/var/lib/flatpak/exports/share/glib-2.0/schemas/gschemas.compiled", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/home/user/.local/share/flatpak/exports/share/glib-2.0/schemas/gschemas.compiled", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/home/user/.local/share/glib-2.0/schemas/gschemas.compiled", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
readlink("/home/user/.cache/ui.wifiman.com/**", 0x7fff807866c0, 1023) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/home/user/.themes/adw-gtk3/gtk-3.0/gtk.gresource", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/usr/share/locale/locale.alias", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/usr/share/egl/egl_external_platform.d", O_RDONLY|O_NONBLOCK|O_CLOEXEC|O_DIRECTORY) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/etc/glvnd/egl_vendor.d", O_RDONLY|O_NONBLOCK|O_CLOEXEC|O_DIRECTORY) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/usr/share/glvnd/egl_vendor.d", O_RDONLY|O_NONBLOCK|O_CLOEXEC|O_DIRECTORY) = -1 ENOENT (No such file or directory)
stat("/dev/char/195:254", 0x7fff80775b60) = -1 ENOENT (No such file or directory)
stat("/home/user/.nv/GLCache", 0x7fff80773c80) = -1 ENOENT (No such file or directory)
stat("/dev/char/195:254", 0x7fff80775840) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/etc/machine-info", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/home/user/.nv/GLCache", 0x7fff80781170) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/home/user/.config/user-dirs.dirs", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
readlink("/home/user/.cache/ui.wifiman.com/**", 0x7fff8077c430, 1023) = -1 ENOENT (No such file or directory)
readlink("/home/user/.cache/ui.wifiman.com/**", 0x7fff8077c430, 1023) = -1 ENOENT (No such file or directory)
```
It tries to read: `~/.cache/ui.wifiman.com/**`, which exists:
```bash
$ ls -TL 2 ~/.cache/ui.wifiman.com/
/home/luke/.cache/ui.wifiman.com
├── assets
│   ├── devices
│   │   ├── ...png
│   │   └── ...png
│   └── uidb.json
└── window_stats.json
```

3. Do you know if the app is just a browser trying to load a webpage? Because `ui.wifiman.com` is not a valid domain
