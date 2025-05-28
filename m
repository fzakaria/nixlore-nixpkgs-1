From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/console: useXkbConfig is broken
Date: Wed, 28 May 2025 07:01:08 +0000
Message-ID: <411374.c2915196997@nixpkgs.nixlore.dev>
In-Reply-To: <411374@nixpkgs.nixlore.dev>
References: <411374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/411374#issuecomment-2915196997
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you see the failure at system build time or bot/run time?

At system build.

> I tried to reproduce it on a minimal flake (to bisect) and I don't see any errors. Looks like I need some bits of xorg client.

Thanks for trying, and for sharing that minimal `flake.nix`. I personally had to add a `fileSystems` attribute set there (copied from my real life setup) and I had to set `boot.loader.systemd-boot.enable` to avoid a few assertions.

Anyway, I too failed to reproduce the issue. It might be helpful to narrow down the bisect range to this `nixpkgs` update:

```
    • Updated input 'nixpkgs':
        'github:nixos/nixpkgs/b024ced1aac25639f8ca8fdfc2f8c4fbd66c48ef?narHash=sha256-fusHbZCyv126cyArUwwKrLdCkgVAIaa/fQJYFlCEqiU%3D' (2025-04-17)
      → 'github:nixos/nixpkgs/62b852f6c6742134ade1abdd2a21685fd617a291?narHash=sha256-R5HJFflOfsP5FBtk%2BzE8FpL8uqE7n62jqOsADvVshhE%3D' (2025-05-25)
```

I might give this more effort later on. For reference, here's my `nixos-configs` repo:

https://gitlab.com/doronbehar/nixos-configs
