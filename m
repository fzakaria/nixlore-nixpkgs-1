From: "iFreilicht" <iFreilicht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: system.autoUpgrade relies on deprecated functionality for flakes
Date: Tue, 22 Oct 2024 07:42:43 +0000
Message-ID: <349734.c2428500303@nixpkgs.nixlore.dev>
In-Reply-To: <349734@nixpkgs.nixlore.dev>
References: <349734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/349734#issuecomment-2428500303
X-GitHub-Login: iFreilicht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Agreed, this is a usability issue now and will become a major regression later on.

Interestingly, `--update-input` in this case isn't even directly parsed by `nix`, [but by `nixos-rebuild`](https://github.com/NixOS/nixpkgs/blob/deeb93f8eb4e53b52b4d22e1d30d2caa47aecb20/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh#L344C1-L347C19). It does just forward this to `nix` right now, but as it parses the flag itself, we have multiple options for fixing this:

1. Run `nix flake update <input>` for every `--update-input <input>` flag `nixos-rebuild` receives
2. Run `nix flake update` (to update all inputs) by default when `--flake` is passed
3. Add a new flag `--update-all-inputs` that will run `nix flake update` first

I personally would vote for implementing options 1 and 2. I believe the default that most people would expect when adding a configuration like this:
```
system.autoUpgrade = {
  enable = true;
  flake = inputs.self.outPath;
};
```
is that it "just works", in other words the entire flake gets updated. Still allowing `--update-input` will make this change backwards-compatible and allow for more granularity in case people have inputs in their flake they really don't want to upgrade automatically.

In any case, the current `lockFlags` (stuff like `--commit-lock-file`) will have to be forwarded to `nix flake update`.

The main challenge I see is that we still need to support nix 2.18 (because the breaking changes prevent some users from upgrading), so we need to detect whether the user's nix version supports `nix flake update` and change the behavior only when it does.
