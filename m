From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `services.tor.settings.ORPort` does not allow for flags
Date: Sat, 03 Aug 2024 23:01:53 +0000
Message-ID: <331759.c2267183279@nixpkgs.nixlore.dev>
In-Reply-To: <331759@nixpkgs.nixlore.dev>
References: <331759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/331759#issuecomment-2267183279
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nixupp, indeed the rendering of the documentation [is quite uninformative](https://search.nixos.org/options?channel=24.05&show=services.tor.settings.ORPort&from=0&size=50&sort=relevance&type=packages&query=ORPort):

> 16 bit unsigned integer; between 0 and 65535 (both inclusive) or value "auto" (singular enum) or list of (16 bit unsigned integer; between 0 and 65535 (both inclusive) or value "auto" (singular enum) or (submodule))

One has to [check the source](https://github.com/NixOS/nixpkgs/blob/05405724efa137a0b899cce5ab4dde463b4fd30b/nixos/modules/services/security/tor.nix#L128) to see that `submodule` refers here to an attrset like that:
```nix
settings.ORPort = [ { addr=null; port=1234; NoListen=true; } ]
```
Which sets this in `torrc`:
```
ORPort 1234 NoListen
```

I'm closing the issue, feel free to repoen if something is not working as expected (eg. if the port is not correctly opened in `networking.firewall`).
Note also that `settings.ORPort = mkForce [];` unless `relay.enable == true`.
