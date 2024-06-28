From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] trivial: make pkgs.writeText always fixed output
Date: Fri, 28 Jun 2024 05:27:32 +0000
Message-ID: <318872.c2196168990@nixpkgs.nixlore.dev>
In-Reply-To: <318872@nixpkgs.nixlore.dev>
References: <318872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318872#issuecomment-2196168990
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm afraid I've found some breakage. :(

Since this change, I am no longer able to use maintainers/scripts/update.nix:

```
% nix-shell maintainers/scripts/update.nix --argstr path libinput
this derivation will be built:
  /nix/store/5clkl4i907cym7ryr9gw9b7ajg6san2j-packages.json.drv
building '/nix/store/5clkl4i907cym7ryr9gw9b7ajg6san2j-packages.json.drv'...
error: fixed output derivation 'packages.json' is not allowed to refer to other store paths.
       You may need to use the 'unsafeDiscardReferences' derivation attribute, see the manual for more details.
```
