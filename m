From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/home-assistant: declarative blueprints
Date: Wed, 29 Jan 2025 16:22:45 +0000
Message-ID: <377688.c2622109838@nixpkgs.nixlore.dev>
In-Reply-To: <377688@nixpkgs.nixlore.dev>
References: <377688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377688#issuecomment-2622109838
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You can just symlink them instead and kill all symlinks that lead into the /nix/store. I think one of the other hooks does that already.

I thought about that, but I'm not sure how to type the option in that case. `types.pathInStore` works with a derivation but not with a path literal. It does work when converting a path literal to a string using `"${./blueprint.yaml}"`. I could use
```nix
lib.types.coercedTo lib.types.path (x: "${x}") lib.types.pathInStore
```
