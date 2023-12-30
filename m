From: "rasmus-kirk" <rasmus-kirk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/flood: init
Date: Sat, 30 Dec 2023 07:12:07 +0000
Message-ID: <269726.c1872471153@nixpkgs.nixlore.dev>
In-Reply-To: <269726@nixpkgs.nixlore.dev>
References: <269726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269726#issuecomment-1872471153
X-GitHub-Login: rasmus-kirk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just a suggestion, but maybe add a `dataDir` or option like with `services.rtorrent.dataDir`? If I have lots of services running, I much prefer configuring the stateful directories myself. Take a look at #277220 for this.

Also, do we not need to create the flood user and group in this module? Something like:

```nix
    users.users = mkIf (cfg.user == "flood") {
      flood = {
        group = cfg.group;
        isSystemUser = true;
      };
    };

    users.groups = mkIf (cfg.group == "flood") {
      flood = {};
    };
```
