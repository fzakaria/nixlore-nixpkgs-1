From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nomad: move alias to aliases.nix
Date: Thu, 20 Jun 2024 15:44:23 +0000
Message-ID: <318474.c2181015351@nixpkgs.nixlore.dev>
In-Reply-To: <318474@nixpkgs.nixlore.dev>
References: <318474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318474#issuecomment-2181015351
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yes and no, some are merely convenience aliases.

This usage is obviously wrong:

https://github.com/NixOS/nixpkgs/blob/c5d75bb7f649b41bb4a59ccef454351db79cbab4/pkgs/top-level/aliases.nix#L3

> Will that prevent nixpkgs-update from touching it?

Probably there's something more but

```nix
  inherit (callPackage ../applications/networking/cluster/k3s {
    buildGoModule = buildGo121Module;
    go = go_1_21;
  }) k3s_1_28 k3s_1_29;
  inherit (callPackage ../applications/networking/cluster/k3s {
    buildGoModule = buildGo122Module;
    go = go_1_22;
  }) k3s_1_30;
  k3s = k3s_1_30;
```

k3s doesn't suffer from this.
