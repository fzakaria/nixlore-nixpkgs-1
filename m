From: "nielstholenaar" <nielstholenaar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: tabby
Date: Wed, 12 Mar 2025 17:55:33 +0000
Message-ID: <377950.c2718677533@nixpkgs.nixlore.dev>
In-Reply-To: <377950@nixpkgs.nixlore.dev>
References: <377950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/377950#issuecomment-2718677533
X-GitHub-Login: nielstholenaar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm currently using the version from unstable, because of this issue.

```
{ config, pkgs-unstable, ... }:

{
  disabledModules = [ "services/misc/tabby.nix" ];

  imports = [
    "${pkgs-unstable.path}/nixos/modules/services/misc/tabby.nix"
  ];

  services.tabby = {
    enable = true;
    usageCollection = false;
    acceleration = "cuda";
    package = pkgs-unstable.tabby;
  };
}
```

It seems that the package file in unstable includes cmake within the nativeBuildInputs and at the top of the file in the arguments (i'm new to nix and not sure if this is the correct naming?).
