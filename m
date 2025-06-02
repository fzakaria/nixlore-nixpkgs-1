From: "jf-uu" <jf-uu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] overseerr: init at 1.34.0
Date: Mon, 02 Jun 2025 20:06:40 +0000
Message-ID: <399266.c2932294544@nixpkgs.nixlore.dev>
In-Reply-To: <399266@nixpkgs.nixlore.dev>
References: <399266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399266#issuecomment-2932294544
X-GitHub-Login: jf-uu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So it seems like setting `Group` to an existing group doesn't really do anything useful anyway due to how `DynamicUser` and `StateDirectory` work - the files still end up being owned by `nobody`:

> If DynamicUser= is used, and if the kernel version supports [id-mapped mounts](https://lwn.net/Articles/896255/), the specified directories will be owned by "nobody" in the host namespace and will be mapped to (and will be owned by) the service's UID/GID in its own namespace. For backward compatibility, existing directories created without id-mapped mounts will be kept untouched.

https://www.freedesktop.org/software/systemd/man/latest/systemd.exec.html#RuntimeDirectory=

I'm going to drop the `user` and `group` options entirely as they don't really make sense with `DynamicUser`.

It seems very few other services using `DynamicUser` also expose `user` / `group` options anyway:
```
$ ag -lsQ "DynamicUser =" nixos/modules/services | xargs grep "User = cfg.user;" | wc -l
16
```
