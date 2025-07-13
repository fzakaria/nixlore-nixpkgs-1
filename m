From: "name-snrl" <name-snrl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-rebuild-ng: run upgrade_channels with sudo
Date: Sun, 13 Jul 2025 12:16:21 +0000
Message-ID: <424802.c3067013264@nixpkgs.nixlore.dev>
In-Reply-To: <424802@nixpkgs.nixlore.dev>
References: <424802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424802#issuecomment-3067013264
X-GitHub-Login: name-snrl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> it will silently upgrade `nixos` user channel

Oh, no, it doesn't. I see, it only loops over /nix/var/nix/profiles/per-user/root/channels/

___

edit: another "oh". I thought /nix/var/nix/profiles/per-user/root/channels/ isn't world-readable, but it's just symlinks on /nix/store:

```bash
> ls -la /nix/var/nix/profiles/per-user/root/channels
lrwxrwxrwx - root root  1 Jan  1970 nixos -> /nix/store/7wfpz53k2lsa62wg42dg54li0rzkjwrw-nixos/nixos
lrwxrwxrwx - root root  1 Jan  1970 manifest.nix -> /nix/store/2m8whkhdd2y2lgjkxkhvwz207b46bd0w-env-manifest.nix
```

So, yes, is it correct: in cases when nixos-rebuild is run without --sudo and not as root - it would look at /nix/var/nix/profiles/per-user/root/channels/, but updates user's channels
