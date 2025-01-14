From: "mgdbbrt" <mgdbbrt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: niri: mesa error
Date: Tue, 14 Jan 2025 09:52:29 +0000
Message-ID: <373273.c2589471409@nixpkgs.nixlore.dev>
In-Reply-To: <373273@nixpkgs.nixlore.dev>
References: <373273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/373273#issuecomment-2589471409
X-GitHub-Login: mgdbbrt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If Mesa is the problem, the solution here would probably be to pin the version of it used by the Niri package to the one from Ubuntu 24.04
> 
> Assuming that would be the version of Mesa in the working commit [d3c42f1](https://github.com/NixOS/nixpkgs/commit/d3c42f187194c26d9f0309a8ecc469d6c878ce33), something like the following may work in a home-manager configuration:
> 
> ```nix
> { pkgs, ... }:
> 
> let
>   mesa-nixpkgs =
>     import
>       (fetchTarball "https://github.com/NixOS/nixpkgs/archive/d3c42f187194c26d9f0309a8ecc469d6c878ce33.tar.gz")
>       {
>         inherit (pkgs.stdenv.hostPlatform) system;
>         config = { };
>         overlays = [ ];
>       };
> in
> 
> {
>   home.packages = [
>     (pkgs.niri.override { inherit (mesa-nixpkgs) libgbm; })
>   ];
> }
> ```

This does not work because libgbm was not a direct dependency of niri prior to d209d800b7df2d4b05ea1266b14a47cba5da129b.
