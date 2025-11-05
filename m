From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nixos-rebuild switch --flake` fails silently without path
Date: Wed, 05 Nov 2025 10:44:42 +0000
Message-ID: <333979.c3490468970@nixpkgs.nixlore.dev>
In-Reply-To: <333979@nixpkgs.nixlore.dev>
References: <333979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/333979#issuecomment-3490468970
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not a bug, when `--flake` is passed without an argument it basically means "force Flake detection, assume current directory as the Flake root": https://github.com/NixOS/nixpkgs/blob/9aced175e9cc44332f28e6a9f355ef168be8ba66/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/models.py#L107-L108

The error is also reasonable if you run it by mistake (e.g., outside of the directory):

```
$ sudo nixos-rebuild --flake
path '/something' does not contain a 'flake.nix', searching up
error: could not find a flake.nix file
Command 'nix --extra-experimental-features 'nix-command flakes' build --print-out-paths '.#nixosConfigurations."hostname".config.system.build.nixos-rebuild' --no-link' returned non-zero exit status 1.
```

Not sure if the old `nixos-rebuild` handled this poorly, but this is one of the behaviors that we inherited from the old `nixos-rebuild` that can't be changed. So closing this issue.
