From: "sliedes" <sliedes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: neo4j: fails to start with default setup (`enable = true`)
Date: Wed, 05 Mar 2025 03:54:26 +0000
Message-ID: <387167.c2699738176@nixpkgs.nixlore.dev>
In-Reply-To: <387167@nixpkgs.nixlore.dev>
References: <387167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/387167#issuecomment-2699738176
X-GitHub-Login: sliedes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I played a bit with this. This config allows it to start:

```nix
  services.neo4j = {
    enable = true;
    bolt.tlsLevel = "DISABLED";
    https.enable = false;
  };
```

Ok, I don't know neo4j well enough (read: at all) to know if this is something you'd normally want to be configured outside nix? I also tried with only `bolt.tlsLevel = "DISABLED"`, and it failed with `HTTPS set to enabled, but no SSL policy provided`.

Because I don't understand the package, something that I say may be off, but generally I'd think it could be useful (read: wishlist?) to aim for

1. Config with just `enable = true` either works out of the box or fails evaluation with an error message that explains what else must be set
2. Validation on the nix side where reasonably possible; for example, the config with just `tlsLevel = "DISABLED"`. Although I appreciate that there's a balance here and it doesn't make sense to just aim to replicate complex validation from the packaged software.
