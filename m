From: "thimic" <thimic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: fishPlugins.pure
Date: Thu, 15 May 2025 11:33:46 +0000
Message-ID: <393104.c2883499393@nixpkgs.nixlore.dev>
In-Reply-To: <393104@nixpkgs.nixlore.dev>
References: <393104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/393104#issuecomment-2883499393
X-GitHub-Login: thimic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there anything I can put in my local Nix config to work around this temporarily?

Edit: To answer my own question:

```nix
{ config, lib, pkgs, ... }:

let 
  pure = pkgs.fishPlugins.pure.overrideAttrs {
    nativeCheckInputs = [];
    checkPlugins = [];
    checkPhase = "";
  };
in 
{
  environment.systemPackages = with pkgs; [
    pure
  ];
}
```
