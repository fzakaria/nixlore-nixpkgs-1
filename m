From: "tmuehlbacher" <tmuehlbacher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ninja: add `--verbose` to build flags
Date: Sat, 01 Jun 2024 15:11:39 +0000
Message-ID: <312954.c2143481832@nixpkgs.nixlore.dev>
In-Reply-To: <312954@nixpkgs.nixlore.dev>
References: <312954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312954#issuecomment-2143481832
X-GitHub-Login: tmuehlbacher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess the size depends on how much local builds you do compared to how much you get from the binary cache. I do use devshells and some local builds and this is on my system currently.

```console
$ du -sh /nix/store /nix/var/log
117G	/nix/store
12M	/nix/var/log
```

Yes, at least Meson just uses the phases from Ninja, both libinput and systemd use Meson, e.g.

But I can live with off by default as well, I can always just do a build with `overrideAttrs` to see the flags and cancel the build if it's a larger project.
