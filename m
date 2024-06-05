From: "kradalby" <kradalby@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nixos-rebuild switch` produces a new generation but does not take effect otherwise
Date: Wed, 05 Jun 2024 07:59:56 +0000
Message-ID: <305161.c2149139246@nixpkgs.nixlore.dev>
In-Reply-To: <305161@nixpkgs.nixlore.dev>
References: <305161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/305161#issuecomment-2149139246
X-GitHub-Login: kradalby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm running into a similar issue where a switch seem to just go into the void with certain packages:

```
[nix-shell:/etc/nixos]# nixos-rebuild switch --flake /etc/nixos#mymachine -v
$ nix --extra-experimental-features nix-command flakes build --out-link /run/user/0/nixos-rebuild.gAce47/nixos-rebuild /etc/nixos#nixosConfigurations."mymachine".config.system.build.nixos-rebuild -v
$ exec /nix/store/vdg0rq7y3l79f09qfr3n0my63r5wmcqn-nixos-rebuild/bin/nixos-rebuild switch --flake /etc/nixos#mymachine -v
building the system configuration...
Building in flake mode.
$ nix --extra-experimental-features nix-command flakes build /etc/nixos#nixosConfigurations."mymachine".config.system.build.toplevel -v --out-link /run/user/0/nixos-rebuild.TYhCk5/result
evaluating derivation 'path:/etc/nixos#nixosConfigurations."mymachine".config.system.build.toplevel'
```

Adding certain packages to `environment.systemPackages` combined with the `/export` hack mentioned above, will make it create a new generation, but adding a package that comes from a flake via an override will just quit after `evaluating derivation`. 

I've tested the exact config and package on another NixOS machine, and it works, so it looks like this machine has come into some sort of unrecoverable state.
