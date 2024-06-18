From: "alapshin" <alapshin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] authelia: 4.37.5 -> 4.38.9
Date: Tue, 18 Jun 2024 21:54:07 +0000
Message-ID: <299309.c2177142950@nixpkgs.nixlore.dev>
In-Reply-To: <299309@nixpkgs.nixlore.dev>
References: <299309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299309#issuecomment-2177142950
X-GitHub-Login: alapshin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> And just a question but is there an easy method to use the new service from this PR like overlays ?

I do it this way.

```
{ lib
, pkgs
, config
, inputs
, ...
}: {
  disabledModules = [
    "services/security/authelia.nix"
  ];
  imports = [
    "${inputs.authelia}/nixos/modules/services/security/authelia.nix"
  ];
   authelia.instances."main" = {
      enable = true;
      package = pkgs.prs.authelia; 
  };

}
```

Where `inputs.authelia` is a flake input definition
```    
inputs.authelia.url = "github:nicomem/nixpkgs/authelia-4.38";
```

and `pkgs.prs.authelia` is a new package from overlay
```
  pr-packages = final: _prev: {
    prs = import inputs.authelia {
      system = final.system;
    };
  };
```
