From: "lschuermann" <lschuermann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networking: don't add extra names to ::1
Date: Sun, 02 Feb 2025 18:47:15 +0000
Message-ID: <362132.c2629510197@nixpkgs.nixlore.dev>
In-Reply-To: <362132@nixpkgs.nixlore.dev>
References: <362132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362132#issuecomment-2629510197
X-GitHub-Login: lschuermann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alternatively, I'd propose that we can sidestep this issue for users where it causes issues, by effectively doing what seems to be the default post-installation setup on an AlmaLinux system, and allow a user to opt out of propagating their system's FQDN to `/etc/hosts` entirely (e.g., using a `networking.addFQDNToHosts = false;` that is `true` by default`). What do you think?

`/etc/hosts` from a fresh AlmaLinux install:
```
[root@myserver ~]# cat /etc/hosts
127.0.0.1   localhost localhost.localdomain localhost4 localhost4.localdomain4
::1         localhost localhost.localdomain localhost6 localhost6.localdomain6
```
