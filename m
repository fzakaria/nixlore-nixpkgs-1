From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: add `system.build.toplevelFor.<system>`
Date: Thu, 10 Oct 2024 13:03:09 +0000
Message-ID: <347549.c2405036762@nixpkgs.nixlore.dev>
In-Reply-To: <347549@nixpkgs.nixlore.dev>
References: <347549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347549#issuecomment-2405036762
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see. What if we made `nixos-rebuild build-vm` force the `nixpkgs.hostPlatform` to the current one?
That way we can evaluate the right config right away.
`nixosSystem` returns a set before doing any module evaluation
```
nix-repl> (lib.nixosSystem { modules = throw "ha!"; }).extendModules
«lambda extendModules @ /nix/store/sff1nsrfnhjwxgs44mmwza1yzwp35dvs-source/nixos/lib/eval-config.nix:114:21»
```
This means that we only have to evaluate the system once; just as efficient as a normal eval:
```nix
nixosConfigurations.foo.extendModules { modules = [ { nixpkgs.hostPlatform = lib.mkForce $system; } ]; }
```
`$system` would have to be replaced by the value of `$(nix-instantiate builtins.currentSystem --expr --eval)`, which `nixos-rebuild` can do.

`nix build` doesn't have `--apply` but that doesn't have to stop us. (In fact, this style of invocation is better for memory use, at a small-ish time cost)
```bash
name=foo
system=aarch64-linux
drv="$(nix eval --raw .#nixosConfigurations.$name \
  --apply 'original:
    let configuration = original.extendModules { modules = [ ({ lib, ... }: {
      _file = "<nixos-rebuild build-vm override>";
      nixpkgs.hostPlatform = lib.mkForce "'$system'";
    }) ]; };
    in configuration.config.system.build.toplevel.drvPath' )"
nix-store -r "$drv"
```
We could make similar functionality available in the `nixos` library for when you want to use it in an expression instead of a command. If we add the `nixos` library that corresponds to the config to the configuration object, we can even get nice reuse, and a shorter `--apply` expression like `original: original.nixos-lib.toBuildVM original $system`. Or we could even make it a configuration-level attribute: `original: original.toBuildVM $system`
