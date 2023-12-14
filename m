From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bug: appimage-run fails to run any appimage
Date: Thu, 14 Dec 2023 23:38:19 +0000
Message-ID: <269721.c1856973275@nixpkgs.nixlore.dev>
In-Reply-To: <269721@nixpkgs.nixlore.dev>
References: <269721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269721#issuecomment-1856973275
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So for one, if you really just wanna get things working for now, you could revert back to the previous chrootenv based approach by specifying the appimage-run package (e.g. in your environment.sysemPackages or similar) like this:

```nix
with pkgs; appimage-run.override { buildFHSEnv = buildFHSEnvChroot; }
```

This would use the script that I erroneously referred to previously which shouldn't suffer from that problem.

When it comes to actually making the bubblewrap version do that I can't seem to find an easy way that doesn't result in copy&pasting half the code though, since the relevant parts seem to be part of a let binding, which can't be easily overriden to my knowledge (i.e. changing the code itself, not its parameters).
However on second glance the more restrictive mounting wouldn't even solve your problem, as bubblewrap in this case would just not mount the directory at all then, neither read-write nor read-only, leaving you with a technically writable filesystem in its place but not one that actually uses your persistent directories either.

The path of */nix* is [explicitly]https://github.com/NixOS/nixpkgs/blob/9b9778125203413c8c30023be36ff7b8d3db9474/pkgs/build-support/build-fhsenv-bubblewrap/default.nix#L119) excluded [from the auto-mounting](https://github.com/NixOS/nixpkgs/blob/9b9778125203413c8c30023be36ff7b8d3db9474/pkgs/build-support/build-fhsenv-bubblewrap/default.nix#L164) which leads me to believe that the */nix* directory is subject to assumptions which stretch throughout nixpkgs; as far as I see it you shouldn't put your own data in */nix*, as the structure of */nix* is part of how NixOS handles things internally. The [impermanence flake](https://github.com/nix-community/impermanence) which you are using does not use a subdirectory of */nix* in its documentation either, and using a path like */persistence* or anything else that is outside the ignored directories (or special directories like *proc*, *sys*, etc.) would work just fine.
If you are *really* set on using that specific directory your best bet would likely be to somehow overwrite the *extraBwrapArgs* using an overlay like this:

```nix
# use via `pkgs.extend` or add to `overlays`
(final: prev: { buildFHSEnvBubblewrap = (args@{ extraBwrapArgs ? [], ... }: prev.buildFHSEnvBubblewrap (args // { extraBwrapArgs = extraBwrapArgs ++ [ "--bind /nix/persistent /nix/persistent" ]; })); })
```

TL;DR: I think the *entire* nixpkgs structure and the way that the */nix* directory is laid out and used assume that you do not store any custom data in there and the easiest solution would be to store your persistent data quite literally anywhere else.
