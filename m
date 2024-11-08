From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Xwayland-satellite broken on master
Date: Fri, 08 Nov 2024 16:12:36 +0000
Message-ID: <352725.c2465148022@nixpkgs.nixlore.dev>
In-Reply-To: <352725@nixpkgs.nixlore.dev>
References: <352725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/352725#issuecomment-2465148022
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See my [other comment](https://github.com/NixOS/nixpkgs/pull/354326#issuecomment-2465105609)

I can't check if this is a Mesa issue since I have only have a NVIDIA card; I'm hesitant to say it is though, as there are no upstream bug reports of this to my knowledge

>  Turns out, a lot of things depend on mesa, and [my computer didn't like that rebuild very much](https://gaysex.cloud/notes/a02s0mmrn7mk00n8).

You may want to try [`system.replaceRuntimeDependencies`](https://nixos.org/manual/nixos/stable/options.html#opt-system.replaceRuntimeDependencies)

```nix
{ pkgs, inputs, ... }:
let
  nixpkgs-master = inputs.nixpkgs-master.legacyPackages.${pkgs.stdenv.hostPlatform.system};
in
{
  system.replaceRuntimeDependencies = [
    { original = pkgs.mesa; replacement = nixpkgs-master.mesa; }
    { original = pkgs.i686Linux.mesa; replacement = nixpkgs-master.i686Linux.mesa; }
  ];
}
```
