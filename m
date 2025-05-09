From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/postgresql: improve local peer authentication with default map
Date: Fri, 09 May 2025 11:19:29 +0000
Message-ID: <404315.c2866175316@nixpkgs.nixlore.dev>
In-Reply-To: <404315@nixpkgs.nixlore.dev>
References: <404315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404315#issuecomment-2866175316
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I changed things, so that the maps are now targeting specific users as proposed above.

I'm not sure about the documentation and/or the RFC42-style parts, yet. We probably should discuss the latter first, before talking about the former.

Since we're not dealing with classic config format lines, where options are assigned values, a straight mapping to an attrset is not possible. What we could do, however, is to disallow / discourage freeform entries to pg_ident, and instead add a structured option, which:
- enforces a 1:1 mapping between map and database role
- adds a respective pg_hba.conf line automatically.

This would be rather easy. Instead of the following:

```nix
services.postgresql = {
  identMap = ''
    hydra hydra hydra
    hydra hydra-queue-runner hydra
    hydra hydra-www hydra
    hydra root hydra
  '';
  authentication = ''
    local all hydra peer map=hydra
  '';
};
```

the hydra module would just do the following:

```nix
services.postgresql.peerAuth = {
  hydra = [
    "hydra"
    "hydra-queue-runner"
    "hydra-ww"
    "root"
  ];
};
```

with the same effect on the two config files.

WDYT? Is that the direction you're thinking, too?
