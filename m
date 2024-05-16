From: "bb010g" <bb010g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lx-music-sync-server: init at 2.1.2, nixos/lx-music-sync-server: init module
Date: Thu, 16 May 2024 16:06:06 +0000
Message-ID: <311637.c2115640845@nixpkgs.nixlore.dev>
In-Reply-To: <311637@nixpkgs.nixlore.dev>
References: <311637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311637#issuecomment-2115640845
X-GitHub-Login: bb010g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Anyway, I'll still use `/var/{log,lib}/lx-music-sync-server/` unless there is a better option.

I'd refer to [systemd.unit(5)] and [file-hierarchy(7)]. In systemd units, you should pass `%S/lx-music-sync-server` and `%L/lx-music-sync-server` to the daemon, which also allows the use of `DynamicUser=` (see [systemd.exec(5)].

> Although this can be easily implemented in its NixOS module, it's a bit harder to use this path if we run it directly, since root permission is needed or we must manually `mkdir` and `chmod` relevant files and directory for this program.

If the default NixOS module uses `DynamicUser=`, this won't be an issue. If the module's unit(s) don't use `DynamicUser=`, NixOS's machinery for [systemd-tmpfiles(8)] should be used.

***

Also, please fixup your commits instead of pushing new ones, especially if you're going to add a module definition commit.

[file-hierarchy(7)]: <https://www.freedesktop.org/software/systemd/man/255/file-hierarchy.html>
[systemd-tmpfiles(8)]: <https://www.freedesktop.org/software/systemd/man/255/systemd-tmpfiles.html>
[systemd.exec(5)]: <https://www.freedesktop.org/software/systemd/man/255/systemd.exec.html>
[systemd.unit(5)]: <https://www.freedesktop.org/software/systemd/man/255/systemd.unit.html>
