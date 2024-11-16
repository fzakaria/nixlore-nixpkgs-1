From: "al3xtjames" <al3xtjames@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Infinite recursion after 19a4941 ("nixos/resolvconf: add a resolvconf group")
Date: Sat, 16 Nov 2024 07:35:30 +0000
Message-ID: <353225.c2480464910@nixpkgs.nixlore.dev>
In-Reply-To: <353225@nixpkgs.nixlore.dev>
References: <353225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353225#issuecomment-2480464910
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This works around the infinite recursion:
```nix
{ config, ... }:
  users.users.root.openssh.authorizedKeys.keys =
    builtins.concatMap
    (
      user:
        if builtins.elem "wheel" user.extraGroups
        then user.openssh.authorizedKeys.keys
        else []
    )
    (builtins.attrValues config.users.users);
}
```
Though it depends on [`users.users.<name>.extraGroups`](https://search.nixos.org/options?channel=24.05&show=users.users.%3Cname%3E.extraGroups) to be explicitly used, unlike [`users.groups.<name>.members`](https://search.nixos.org/options?channel=24.05&show=users.groups.%3Cname%3E.members) (since https://github.com/NixOS/nixpkgs/pull/132836).
