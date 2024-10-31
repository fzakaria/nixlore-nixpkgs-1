From: "LukaDeka" <LukaDeka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: seaf-server installing unstable branch fails (Unsupported upgrade)
Date: Thu, 31 Oct 2024 23:29:09 +0000
Message-ID: <352657.c2451015218@nixpkgs.nixlore.dev>
In-Reply-To: <352657@nixpkgs.nixlore.dev>
References: <352657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/352657#issuecomment-2451015218
X-GitHub-Login: LukaDeka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your response! I got help externally, and will drop the fix here.

`configuration.nix`
```nix
  nixpkgs.overlays =
  [(final: prev: {
    seafile = pkgs.unstable.seafile;
  })];

  disabledModules = [ "services/networking/seafile.nix" ];
  ```
  
`seafile.nix`
  ```nix
{ config, pkgs, inputs, ... } @ args:

let
  unstable = inputs.unstable.legacyPackages.${pkgs.system};
in
{
  imports = [ "${args.inputs.unstable}/nixos/modules/services/networking/seafile.nix" ];

  services.seafile = {
    enable = true;
    seahubPackage = unstable.seahub;
    # ...
```
This solved my infinite recursion problem. Seafile is still broken, but it at least runs now.
