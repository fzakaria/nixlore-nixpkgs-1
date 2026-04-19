From: "ynty" <ynty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to add / run packages with pixi
Date: Sun, 19 Apr 2026 09:33:46 +0000
Message-ID: <316443.c4275612259@nixpkgs.nixlore.dev>
In-Reply-To: <316443@nixpkgs.nixlore.dev>
References: <316443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/316443#issuecomment-4275612259
X-GitHub-Login: ynty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I prefer using `pkgs.buildFHSUserEnv` to wrap `pixi` installed using home-manager (so that I don't have to use `nix develop` and bash).
> 
> Here's what I did:
> 
> { lib, pkgs, ... }:
> {
>   home.packages = [
>     (pkgs.buildFHSUserEnv {
>       name = "pixi";
>       runScript = "pixi";
>       targetPkgs = pkgs: with pkgs; [ pixi ];
>     })
>   ];
> }

Is it a good idea to provide a `pixi-fhs` package in nixpkgs (like `vscode-fhs`, `zed-editor-fhs`, etc.)?
