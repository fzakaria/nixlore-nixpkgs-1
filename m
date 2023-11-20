From: "ParetoOptimalDev" <ParetoOptimalDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-fhs-userenv-bubblewrap: create a link to `/bin/ldconfig` in `/sbin`
Date: Mon, 20 Nov 2023 19:58:52 +0000
Message-ID: <268499.c1819710153@nixpkgs.nixlore.dev>
In-Reply-To: <268499@nixpkgs.nixlore.dev>
References: <268499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268499#issuecomment-1819710153
X-GitHub-Login: ParetoOptimalDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Will test this on my machine using:

```
NIXPKGS_ALLOW_UNFREE=1 nix run --impure github:nixos/nixpkgs/pull/268499/head#steam
```

I made sure I have:

```nix
  hardware.opengl = {
    enable = true;
    driSupport = true;
    driSupport32Bit = true;
}
```

Edit: Either I have some other issue as well, this can't be tested like this, or the change isn't enough to fix:

```
steam.sh[88715]: Error: You are missing the following 32-bit libraries, and Steam may not run:
libc.so.6
```

Since your change adds `/sbin/ldconfig` I think maybe this output might be more useful:

```
$ NIXPKGS_ALLOW_UNFREE=1 nix run --impure github:nixos/nixpkgs/pull/268499/head#steam-run which ldconfig
/usr/bin/ldconfig
```

I expected that to be /sbin/ldconfig given your change, but I'm not confident it should be.
