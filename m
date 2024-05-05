From: "zvolin" <zvolin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tiny-dfr: init at 0.2.0
Date: Sun, 05 May 2024 18:10:10 +0000
Message-ID: <277549.r2039761970@nixpkgs.nixlore.dev>
In-Reply-To: <277549@nixpkgs.nixlore.dev>
References: <277549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277549#pullrequestreview-2039761970
X-GitHub-Login: zvolin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

can confirm it works perfectly for me on m2 pro with following config:

```nix
{ lib, pkgs, config, inputs, ... }:

{
  options.services.tiny-dfr.enable = lib.mkEnableOption "tiny-dfr";

  config = lib.mkIf config.services.tiny-dfr.enable (let
    tiny-dfr = inputs.nixpkgs-alyssais.legacyPackages.aarch64-linux.tiny-dfr;
  in {
    environment.systemPackages = [ tiny-dfr ];
    systemd.packages = [ tiny-dfr ];
    services.udev.packages = [ tiny-dfr ];

    environment.etc."tiny-dfr/screenshot.svg".text = ''
       ...some new svg
    '';

    environment.etc."tiny-dfr/config.toml".text = ''
      ...some tweaks
      '';
  });
}
```

Reviewed-by: zvolin <zvolin@users.noreply.github.com>
