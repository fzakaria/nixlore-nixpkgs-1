From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos-option: rewrite as a nix script
Date: Tue, 30 Jul 2024 02:22:55 +0000
Message-ID: <313497.c2257334747@nixpkgs.nixlore.dev>
In-Reply-To: <313497@nixpkgs.nixlore.dev>
References: <313497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313497#issuecomment-2257334747
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One thing I've noticed is the cpp version of nixos-option can handle options with a trailing dot (useful when using https://github.com/nix-community/nix-zsh-completions/blob/master/_nixos-option for auto completion):

```
$ nix shell nixpkgs#nixos-option
$ nixos-option -I nixos-config=/etc/nixos/configuration.nix -r boot.loader.generationsDir.        
boot.loader.generationsDir.copyKernels = false;
boot.loader.generationsDir.enable = false;

$ nixos-option -I nixos-config=/etc/nixos/configuration.nix boot.loader.generationsDir.copyKernels.
Note: showing boot.loader.generationsDir.copyKernels instead of boot.loader.generationsDir.copyKernels.
Value:
false
...
```

while the nix script version can not:

```
$ nixos-option -r boot.loader.generationsDir.
error:
       … while calling the 'throw' builtin
...

$ nixos-option boot.loader.generationsDir.copyKernels.   
error:
       … while calling the 'throw' builtin
...
```
