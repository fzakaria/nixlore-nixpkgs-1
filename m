From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Inconsistent `dates` input types between `nix.gc`, `nix.optimise`, and `system.autoUpgrade`
Date: Mon, 30 Sep 2024 18:46:21 +0000
Message-ID: <345573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/345573
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
`nix.gc`, `nix.optimise` and `system.autoUpgrade` all provide a `dates` option that lets you control when their timers go off. All of these options follow the same specification for `systemd.time`. However, they disagree on how the time should be inputted. 

`nix.gc` and `system.autoUpgrade` expect an inputted string. Their implementation *slightly* differs, as only `nix.gc` uses a `singleLineStr` rather than an `str`, but in practice it's the same. For providing multiple dates to check for, you would set it with a comma and no spaces, like this: 
```nix
dates = "Sat,Sun";
```
However, `nix.optimise` takes a different stance. It expects a list of strings. For multiple dates, you would input it like this: 
```nix
dates = [ "Sat" "Sun" ];
```
There's a quirk here, though. You could also input it like this, and it still seems to be valid syntax: 
```nix
dates = [ "Sat,Sun" ];
```

I think ideally, these would be more standardized. The list approach seems like the more sensible approach to take. There is the slight bit of cursed logic with a single list value being able to contain multiple dates, but I'm not sure of a way around this. 

(I would make the PR myself, but I'm not really experienced with deprecating existing options. If anyone has a good example of how this is done, let me know, and I'll make a PR!)

Relevant links: 
[`nix.optimise` source code](https://github.com/NixOS/nixpkgs/blob/7eee17a8a5868ecf596bbb8c8beb527253ea8f4d/nixos/modules/services/misc/nix-optimise.nix)
[`system.autoUpgrade` source code](https://github.com/NixOS/nixpkgs/blob/59216d70ef8c65b1e71ebe90e9c7f1c066b15e67/nixos/modules/tasks/auto-upgrade.nix#L3)
[`nix.gc` source code](https://github.com/NixOS/nixpkgs/blob/7eee17a8a5868ecf596bbb8c8beb527253ea8f4d/nixos/modules/services/misc/nix-gc.nix)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/345573
