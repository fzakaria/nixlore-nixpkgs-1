From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.05] netbird-ui: 0.28.9 -> 0.29.0
Date: Wed, 11 Sep 2024 17:17:24 +0000
Message-ID: <341126.c2344256446@nixpkgs.nixlore.dev>
In-Reply-To: <341126@nixpkgs.nixlore.dev>
References: <341126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341126#issuecomment-2344256446
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hola @misuzu, might I ask how you review these PRs? Do you pull the current state of upstream and try to replicate the commit? Or is there anything else we can do to verify that the package is in fact not broken? :)

You can run the NixOS test locally (in a nixpkgs repo)
```
nix run nixpkgs#gh -- pr checkout -f 341126  # fetch the pr
nix-build . --no-out-link -A nixosTests.netbird  # run the test
```

If everything is fine you can then try running your system with this pr and checking that netbird works (in your system's repo)
```
nix flake lock --override-input nixpkgs /path/to/nixpkgs  # use local nixpkgs copy for the system
nixos-rebuild test -L --use-remote-sudo --flake .  # switch to the new system without making it default
```
