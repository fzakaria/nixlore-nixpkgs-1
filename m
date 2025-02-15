From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] haskellPackages: clean up broken packages' configuration
Date: Sat, 15 Feb 2025 13:39:34 +0000
Message-ID: <381864.c2660929903@nixpkgs.nixlore.dev>
In-Reply-To: <381864@nixpkgs.nixlore.dev>
References: <381864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381864#issuecomment-2660929903
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here, I used the following snippets:

Finding duplicates in `broken.yaml`:
```
yq -r '."broken-packages" | group_by(.) | map(select(length>1) | .[0])' pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
```

Removing configuration for broken packages:

```
yq -r '."broken-packages" | join("|")' pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml \
| xargs -i sed -Ei '/^  ({}) =.*;( *#.*$)?$/d' pkgs/development/haskell-modules/configuration-common.nix
```

This only removes one-liners (i.e. including trailing `;`). IIRC, I also adjusted the command to replace other cases, but then had to manually check/fix them. Didn't write that one down, apparently.

So.. yeah - none of that is really "automation-ready", I would say.
