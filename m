From: "mksafavi" <mksafavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Module Request: nixos/lms
Date: Sun, 29 Jun 2025 11:45:52 +0000
Message-ID: <420735.c3016623823@nixpkgs.nixlore.dev>
In-Reply-To: <420735@nixpkgs.nixlore.dev>
References: <420735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/420735#issuecomment-3016623823
X-GitHub-Login: mksafavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This will we nice to have. 
Are there any specific options that you think it needs?
I'll create a draft PR to discuss what options we should add to it.


This is the my current configuration for lms: 
```nix
  systemd.packages = with pkgs; [ lms ];
  systemd.services.lmsd = {
    enable = true;
    wantedBy = [ "multi-user.target" ];
  };
  users.groups.lms = { };
  users.users.lms = {
    group = config.users.groups.lms.name;
    isSystemUser = true;
    createHome = true;
    home = "/var/lms";
  };
  services.caddy = {
    enable = true;
    virtualHosts."http://${config.networking.hostName}.lan" = {
      extraConfig = ''
        handle_path  /lms* {
          reverse_proxy http://localhost:5082
        }
      '';
    };
  };
```
