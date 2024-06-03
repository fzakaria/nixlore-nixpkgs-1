From: "MICHAELABICK" <MICHAELABICK@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Julia `withPackages` fails with packages outside of registry
Date: Mon, 03 Jun 2024 20:02:15 +0000
Message-ID: <279853.c2146017169@nixpkgs.nixlore.dev>
In-Reply-To: <279853@nixpkgs.nixlore.dev>
References: <279853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/279853#issuecomment-2146017169
X-GitHub-Login: MICHAELABICK
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To add on, I think it would be quite helpful if you could use a relative path too. To extend the original example, it would be great if the following would work:
```nix
{ pkgs ? import <nixpkgs> { } }:

(pkgs.julia.withPackages.override {
  packageOverrides = {
    "CellFishing" = ./CellFishing;
  };
}) [ "CellFishing" ]
```
