From: "spiage" <spiage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos-rebuild: Fix quoting in build-image output, improve docs
Date: Wed, 23 Apr 2025 15:40:22 +0000
Message-ID: <398529.c2824730768@nixpkgs.nixlore.dev>
In-Reply-To: <398529@nixpkgs.nixlore.dev>
References: <398529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398529#issuecomment-2824730768
X-GitHub-Login: spiage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

broken nixos-rebuild, line 868, "   | jq -r . "
```
        if [[ -z $buildingAttribute ]]; then
            imageName="$(
                runCmd nix-instantiate --eval --strict --json --expr \
                "let
                    value = import \"$(realpath $buildFile)\";
                    set = if builtins.isFunction value then value {} else value;
                in set.${attr:+$attr.}config.system.build.images.$imageVariant.v.passthru.filePath" \
                "${extraBuildFlags[@]}"
        | jq -r .
            )"
``` 
```
❯ nixos-rebuild -v -L switch --flake .
$ cat /proc/sys/kernel/hostname
$ nix --extra-experimental-features nix-command flakes build --out-link /tmp/nixos-rebuild.FQN5AJ/nixos-rebuild .#nixosConfigurations."a7".config.system.build.nixos-rebuild -v -L
$ exec /nix/store/f2zrxs682q0ql7d3llbkgp16580mzac7-nixos-rebuild/bin/nixos-rebuild -v -L switch --flake .
$ cat /proc/sys/kernel/hostname
/nix/store/f2zrxs682q0ql7d3llbkgp16580mzac7-nixos-rebuild/bin/nixos-rebuild: line 868: syntax error near unexpected token `|'
```
