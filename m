From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] postgresql: refactor and cleanup
Date: Fri, 08 Mar 2024 18:52:53 +0000
Message-ID: <292993.c1986235150@nixpkgs.nixlore.dev>
In-Reply-To: <292993@nixpkgs.nixlore.dev>
References: <292993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292993#issuecomment-1986235150
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Regarding [32badde](https://github.com/NixOS/nixpkgs/commit/32badde1f653b338314378e8918b036f538ea8ad): I'm not sure I understand the rationale behind moving things around there.

Before this change, I would have to add this for a new version:

```nix
    postgresql_17 = import ./17.nix {
      this = self.postgresql_17;
      thisAttr = "postgresql_17";
      inherit self;
    };
```

In theory, there are 4 chances to get it wrong: Any of the 17s.

After this change, I just need to do this:

```nix
    postgresql_17 = ./17.nix;
```

Granted.. after the later changes to remove `this` and `thisAttr` (next PR), there is less chance to go wrong here.

Another thing is, that with the old structure someone could theoretically come up later and add some version specific arguments in `default.nix`. But that's certainly something we don't want, that's what we have the versioned files for. After the change this would be much harder to do, so I expect nobody to try ;)
