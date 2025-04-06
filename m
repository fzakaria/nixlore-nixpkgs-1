From: "no-mood" <no-mood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/factorio: disable builting mods introduced with Factorio Space Age
Date: Sun, 06 Apr 2025 21:30:20 +0000
Message-ID: <392183.c2781682263@nixpkgs.nixlore.dev>
In-Reply-To: <392183@nixpkgs.nixlore.dev>
References: <392183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/392183#issuecomment-2781682263
X-GitHub-Login: no-mood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure why it works now (having upgraded to the latest experimental version) with this fix. Here's how I got it to work::
```
{
  pkgs,
  config,
  lib,
  ...
}:
let
  placeholder = config.sops.placeholder;
  mod-list-json = pkgs.writeText "mod-list.json" (
    builtins.toJSON {
      mods = [
        {
          name = "base";
          enabled = true;
        }
        {
          name = "elevated-rails";
          enabled = false;
        }
        {
          name = "quality";
          enabled = false;
        }
        {
          name = "space-age";
          enabled = false;
        }
      ];
    }
  );
in
{

  services.factorio = {
    enable = true;
    openFirewall = true;
    package = pkgs.factorio-headless-experimental;
  };
  # Service tends to fail when system is booting up, this gives it time to try again once network is online
  systemd.services.factorio.serviceConfig.RestartSec = 10;
  systemd.services.factorio.postStart = ''
    cat ${mod-list-json} > /var/lib/${config.services.factorio.stateDirName}/mods/mod-list.json
  '';
}
```
 I've tried this before without success. Feedback welcome :)
