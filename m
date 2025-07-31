From: "landure" <landure@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild --target-host fails over ssh with --use-remote-sudo and `RequestTTY=force` in NIX_SSHOPTS
Date: Thu, 31 Jul 2025 19:41:49 +0000
Message-ID: <282856.c3141142938@nixpkgs.nixlore.dev>
In-Reply-To: <282856@nixpkgs.nixlore.dev>
References: <282856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/282856#issuecomment-3141142938
X-GitHub-Login: landure
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure it's linked, but this issue appeared for me  during nix store contents copying after I've enabled [Zellij](https://zellij.dev/) bash integration in [Home Manager](https://nix-community.github.io/home-manager/) for my session when runing:

```bash
NIX_SSHOPTS="-tt" nixos-rebuild switch --target-host user@ip --use-remote-sudo --flake .#hostname
```

Since the error states clearly `multiplexed sessions`, my guess is that `tmux` or `zellij` use is part of the cause.
Surprisingly, directly running `nix-copy-closure` works without any error:

```bash
nix-copy-closure --to user@ip /nix/store/p6n8p7w2h87jwykvsgfiacsqmnr88zsl-nixos-system-hostname-25.11.20250725.7fd36ee
```
