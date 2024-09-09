From: "soupdiver" <soupdiver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: newt-0.52.24 on darwin
Date: Mon, 09 Sep 2024 12:20:40 +0000
Message-ID: <340728.c2337976097@nixpkgs.nixlore.dev>
In-Reply-To: <340728@nixpkgs.nixlore.dev>
References: <340728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/340728#issuecomment-2337976097
X-GitHub-Login: soupdiver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > yea, that's why I wondered, too.
> > Maybe something else changed to fix it?
> 
> Yes most likely. You are building against master when you do `nix build github:NixOS/nixpkgs/master#newt`, so it works in master. Doesn't work in `24.05`. Would be interesting to see whether it works in unstable.

If I build with and remove my overlay it works
```
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    home-manager.url = "github:nix-community/home-manager/release-24.05";
    home-manager.inputs.nixpkgs.follows = "nixpkgs";
    nix-darwin.url = "github:LnL7/nix-darwin";
    nix-darwin.inputs.nixpkgs.follows = "nixpkgs";
  };
```
