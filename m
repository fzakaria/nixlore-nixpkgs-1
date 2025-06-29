From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/installer: enable networkmanager by default
Date: Sun, 29 Jun 2025 13:19:28 +0000
Message-ID: <420923.c3016692716@nixpkgs.nixlore.dev>
In-Reply-To: <420923@nixpkgs.nixlore.dev>
References: <420923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420923#issuecomment-3016692716
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should we also do this on the ISO itself?

Follow-up change, since it also requires a manual change and I don't want to block this relatively uncontroversial change on that.

> I would be a bit careful about how much it increases the image size

Yeah, that bit worries me, actually. We would need to strip it down quite a bit.

```shell
# baseline
-r--r--r-- 2 root root 1679605760  1. Jan 1970  nixos-minimal-25.11pre56789.gfedcba-x86_64-linux.iso
# with networkmanger (+239 MiB)
-r--r--r-- 2 root root 1930952704  1. Jan 1970  nixos-minimal-25.11pre56789.gfedcba-x86_64-linux.iso
# without recommended plugins (+38 MiB)
-r--r--r-- 2 root root 1719615488  1. Jan 1970  nixos-minimal-25.11pre56789.gfedcba-x86_64-linux.iso
# without the hard dependency on openconnect (+9 MB)
-r--r--r-- 2 root root 1689534464  1. Jan 1970  nixos-minimal-25.11pre56789.gfedcba-x86_64-linux.iso
```

We can probably shave off 13 MiB more if we yeet modemmanager, though `networking.modemmanager = lib.mkForce false` failed at doing that.
