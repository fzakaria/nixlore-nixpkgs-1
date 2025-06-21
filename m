From: "scvalex" <scvalex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tuwunel: : add package
Date: Sat, 21 Jun 2025 18:04:17 +0000
Message-ID: <415469.c2993701767@nixpkgs.nixlore.dev>
In-Reply-To: <415469@nixpkgs.nixlore.dev>
References: <415469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/415469#issuecomment-2993701767
X-GitHub-Login: scvalex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've started running this from the flake and it seems to work fine as an upgrade to `conduwuit-0.4.6`

```
    tuwunel = {
      url = "github:matrix-construct/tuwunel/v1.1.0";
      inputs.nixpkgs.follows = "nixpkgs";
    };

...

  services.matrix-conduit = {
    enable = true;
    # package = pkgs.conduwuit;
    package = tuwunel.packages."${config.nixpkgs.system}".default;
    settings.global = {
...
    };
  };
  systemd.services.conduit.serviceConfig.ExecStart = lib.mkForce "${
    tuwunel.packages."${config.nixpkgs.system}".default
  }/bin/tuwunel";
```

I wasn't able to get it to compile in nixpkgs due to a `rocksdb-rust` compilation error.  I'll have another go next week unless somebody beats me to it.
