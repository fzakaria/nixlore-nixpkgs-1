From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nh: coerce flake option to string
Date: Thu, 18 Apr 2024 08:21:50 +0000
Message-ID: <305004.c2063304683@nixpkgs.nixlore.dev>
In-Reply-To: <305004@nixpkgs.nixlore.dev>
References: <305004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305004#issuecomment-2063304683
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What value are you using that is not supported?

I tried:
```nix
environment.variables = {
  "FOO" = /etc/nixos;
  # hacky way to say /home/perchun/dotfiles without hardcoding /home/perchun
  # if `/etc/nixos` doesn't work, then just `/home/perchun/dotfiles` won't either
  "BAR" = /. + config.home-manager.users.perchun.home.homeDirectory + "/dotfiles";
};
```
Both were copied to `/nix/store`:
```bash
~ ❯ echo $FOO
/nix/store/92iarj2qa7kfalx247sqa333i995zycr-nixos
~ ❯ echo $BAR
/nix/store/kclrsp4bmz1c1385ljjyk6458i0cr10r-dotfiles
```
