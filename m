From: "savyajha" <savyajha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: Quarto and R
Date: Wed, 24 Apr 2024 16:42:53 +0000
Message-ID: <306240.c2075398582@nixpkgs.nixlore.dev>
In-Reply-To: <306240@nixpkgs.nixlore.dev>
References: <306240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306240#issuecomment-2075398582
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Aman9das You should call `quarto` as a separate package. For example:

```nix
{ pkgs, config, lib, ... }:
with pkgs;
let
 rpkgs = with rPackages; [
     tidyverse
     quarto
     MASS
     quarto
     ISLR2
   ];
 my-r = rWrapper.override {
   packages = rpkgs;
 };
 my-quarto = quarto.override {
   extraRPackages = rpkgs;
 };
in
{
  # R
  environment.systemPackages = with pkgs; [
    my-r
    my-quarto
  ];
}
```
