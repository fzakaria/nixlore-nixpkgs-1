From: "Rexcrazy804" <Rexcrazy804@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Zen Browser
Date: Wed, 26 Feb 2025 17:21:13 +0000
Message-ID: <327982.c2685714626@nixpkgs.nixlore.dev>
In-Reply-To: <327982@nixpkgs.nixlore.dev>
References: <327982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327982#issuecomment-2685714626
X-GitHub-Login: Rexcrazy804
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>   environment.systemPackages = with pkgs; [
>     vim
>         (import ../../packages/zen.nix {
>         appimageTools = pkgs.appimageTools;
>         fetchurl = pkgs.fetchurl;
>       })
> 
>   ];

can't we shorten the import to just:
```nix
  environment.systemPackages = with pkgs; [
    vim
    (callPackage ../../packages/zen.nix {})  # pretty sure you don't need to do pkgs.callPackage since ^ with pkgs; 
  ];

```

Or is there some reason that we can't / the latter is preferred?
