From: "Aman9das" <Aman9das@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: Quarto and R
Date: Wed, 24 Apr 2024 11:45:51 +0000
Message-ID: <306240.c2074754688@nixpkgs.nixlore.dev>
In-Reply-To: <306240@nixpkgs.nixlore.dev>
References: <306240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306240#issuecomment-2074754688
X-GitHub-Login: Aman9das
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```nix
{ pkgs, config, lib, ... }:
with pkgs;
let
 rpkgs = rWrapper.override {
   packages = with rPackages; [
     tidyverse
     quarto
     MASS
     quarto
     ISLR2
   ];
 };
 in
{
  # R
  environment.systemPackages = with pkgs; [
    rpkgs
    quarto
  ];

  environment.variables = rec {
      QUARTO_R = "${rpkgs}/bin/R";
  };
}
```

The above environment variable is needed. Can it be provided as an override?
