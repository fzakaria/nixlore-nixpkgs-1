From: "jennydaman" <jennydaman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to add / run packages with pixi
Date: Fri, 06 Sep 2024 02:41:50 +0000
Message-ID: <316443.c2333077024@nixpkgs.nixlore.dev>
In-Reply-To: <316443@nixpkgs.nixlore.dev>
References: <316443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/316443#issuecomment-2333077024
X-GitHub-Login: jennydaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I prefer using `pkgs.buildFHSUserEnv` to wrap `pixi` installed using home-manager (so that I don't have to use `nix develop` and bash).

Here's what I did:

```nix
{ lib, pkgs, ... }:
{
  home.packages = [
    (pkgs.buildFHSUserEnv {
      name = "pixi";
      runScript = "pixi";
      targetPkgs = pkgs: with pkgs; [ pixi ];
    })
  ];
}
```
