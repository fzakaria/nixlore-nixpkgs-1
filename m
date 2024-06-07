From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: FlareSolverr
Date: Fri, 07 Jun 2024 11:48:30 +0000
Message-ID: <294789.c2154674598@nixpkgs.nixlore.dev>
In-Reply-To: <294789@nixpkgs.nixlore.dev>
References: <294789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/294789#issuecomment-2154674598
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is one on NUR https://github.com/nix-community/nur-combined/blob/master/repos/xddxdd/pkgs/uncategorized/flaresolverr/default.nix#L53

```nix
  systemd.services.flaresolverr = {
    after = [ "network.target" ];
    serviceConfig = {
      User = config.services.jackett.user;
      Group = config.services.jackett.group;
      Restart = "always";
      RestartSec = 5;
      TimeoutStopSec = 30;
      ExecStart = "${pkgs.nur.repos.xddxdd.flaresolverr}/bin/flaresolverr";
    };
    wantedBy = [ "multi-user.target" ];
  };
```
