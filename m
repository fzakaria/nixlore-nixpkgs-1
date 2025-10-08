From: "MarcelRobitaille" <MarcelRobitaille@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KiCAD OpenGL doesn't work anymore
Date: Wed, 08 Oct 2025 02:37:00 +0000
Message-ID: <338062.c3379356637@nixpkgs.nixlore.dev>
In-Reply-To: <338062@nixpkgs.nixlore.dev>
References: <338062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338062#issuecomment-3379356637
X-GitHub-Login: MarcelRobitaille
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just tried `kicad-unstable` from nixpkgs unstable, accelerated graphics are working again!
>
> Though I had to use an overlay to get it to build (see [#335003](https://github.com/NixOS/nixpkgs/issues/335003#issuecomment-2755803376)):
>
> ```
> kicad = (prev.kicad.override {
>   stable = true;
> });
> ```
@SapuSeven how did you get this to work? I have
```nix
{ config, pkgs, ... }:

let
  unstable = import <nixos-unstable> { config = { allowUnfree = true; }; };
in

{
  environment.systemPackages = with pkgs; [
    unstable.kicad
```
but opengl is not working. Sorry if it's a noob question, I'm still relatively new to nix
