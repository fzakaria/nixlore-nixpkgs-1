From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/navidrome: fix settings type
Date: Sat, 18 May 2024 23:50:44 +0000
Message-ID: <312757.c2119032762@nixpkgs.nixlore.dev>
In-Reply-To: <312757@nixpkgs.nixlore.dev>
References: <312757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312757#issuecomment-2119032762
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested this on a config which has the following:

```nix
  services.navidrome = {
    enable = true;
    openFirewall = true;

    settings = {
      Address = "0.0.0.0";
      MusicFolder = "/run/navidrome/media/music";
    };
  };
```

and verified that the default port is in fact preserved, while the user-set settings are merged in:

```
$ nix eval .#nixosConfigurations.$(hostname).config.services.navidrome.settings
{ Address = "0.0.0.0"; MusicFolder = "/run/navidrome/media/music"; Port = 4533; }
```
