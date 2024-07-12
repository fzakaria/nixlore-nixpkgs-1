From: "JPyke3" <JPyke3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: swift-5.8
Date: Fri, 12 Jul 2024 00:00:54 +0000
Message-ID: <320900.c2224137722@nixpkgs.nixlore.dev>
In-Reply-To: <320900@nixpkgs.nixlore.dev>
References: <320900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/320900#issuecomment-2224137722
X-GitHub-Login: JPyke3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hmm, I'm using flakes, via [this template](https://github.com/dustinlyons/nixos-config/).
> 
> I believe it's set to use unstable packages, via this line:
> 
> https://github.com/dustinlyons/nixos-config/blob/main/flake.nix#L4
> 
> Is there some way to revert just the swift package from 24.05 - if you think that might fix this issue?

Is there any particular reason you need to be on `unstable`? Be aware that if you are on `unstable` this is probably going to be coming up a bit.

You can change that line from this:
```nix
nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
```
To this:
```nix
nixpkgs.url = "github:nixos/nixpkgs/nixos-24.05";
```
To change everything to `24.05`

If you just want to switch just `nix-darwin` which isn't entirely recommended, you can have a flake input for both `unstable` and `24.05`:
```nix
nixpkgs.url = "github:nixos/nixpkgs/nixos-24.05";
unstable.url = "github:nixos/nixpkgs/nixos-unstable";
```
And then you can change the `follows` in the Nix input declarations to this (For the inputs you want to follow `unstable` `pkgs` instead):
```
inputs.nixpkgs.follows = "unstable";
```
