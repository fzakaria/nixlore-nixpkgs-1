From: "JonnieCache" <JonnieCache@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nautilus: can't open trash:///
Date: Fri, 30 May 2025 12:33:40 +0000
Message-ID: <412131.c2922277247@nixpkgs.nixlore.dev>
In-Reply-To: <412131@nixpkgs.nixlore.dev>
References: <412131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/412131#issuecomment-2922277247
X-GitHub-Login: JonnieCache
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have this same problem. Using hyprland with uwsm.

```
$ nix-info --host-os -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.8, NixOS, 25.11 (Xantusia), 25.11.20250523.063f43f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"nixos-24.05"`
 - nixpkgs: `/nix/store/khwrmv3vkmc60ig18h90rf0iadis95na-source`

$ echo $GIO_EXTRA_MODULES
/nix/store/0rq9g4rvssd2ldp9x854h49fn0gb2l43-dconf-0.40.0-lib/lib/gio/modules
```

Unfortunately logging out and in again doesn't seem to make any difference for me. However with my minimal desktop environment, logging out just involves `loginctl terminate-session` so it may be the case that some of the typical moving parts aren't present. Pretty sure I do have uwsm set up correctly though, with all the dbus environment and various systemd things working how they're supposed to, prior to this issue anyway.

Not able to get dbus logs right now unfortunately, maybe I will get to that at the start of next week if it's still useful.

(I am using home-manager btw)
