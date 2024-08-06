From: "ASHGOLDOFFICIAL" <ASHGOLDOFFICIAL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] nixos/zapret: init
Date: Tue, 06 Aug 2024 19:19:30 +0000
Message-ID: <327903.c2271980804@nixpkgs.nixlore.dev>
In-Reply-To: <327903@nixpkgs.nixlore.dev>
References: <327903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327903#issuecomment-2271980804
X-GitHub-Login: ASHGOLDOFFICIAL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Options like that should be created:
```nix
    # a better name needed
    ipsetHostsUser = {
      exclude = mkOption {
        type = types.lines;
        default = ''
          10.0.0.0/8
          172.16.0.0/12
          192.168.0.0/16
          169.254.0.0/16
          fc00::/7
          fe80::/10
        '';
        description = "Contents of ipset/zapret-hosts-user-exclude.txt.";
      };
      
      include = mkOption {
        type = types.lines;
        default = "";
        example = "nonexistent.domain";
        description = "Contents of ipset/zapret-hosts-user.txt.";
      };
  
      ipban = mkOption {
        type = types.lines;
        default = "";
        example = "nonexistent.domain";
        description = "Contents of ipset/zapret-hosts-user-ipban.txt.";
      };
    };
```

Then values of these options should be written somewhere. Is there a way (for example, by changing an environment variable) to tell zapret to look for these files in different directory (somewhere in `/etc`, for example). Maybe we can ask bol-van to create such functionality?

Maybe add arguments with default values like `hostsUserExclude ? "notadomen.domain"` to package definition, and then during `configurePhase` or some other phase write these arguments' values to needed files. But in that case module can't be used (I think).
