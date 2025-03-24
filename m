From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flexget: add libtorrent dependency
Date: Mon, 24 Mar 2025 22:14:49 +0000
Message-ID: <391999.c2749520759@nixpkgs.nixlore.dev>
In-Reply-To: <391999@nixpkgs.nixlore.dev>
References: <391999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391999#issuecomment-2749520759
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think you're over complicating it, instead of

```nix
packages = [
    (flexget.overridePythonAttrs (old: { 
        dependencies = old.dependencies 
            ++ flexget.optional-dependencies.transmission; 
    }))
]
```

it could be as simple as 

```nix
packages = [
    flexget
    flexget.optional-dependencies.transmission
]
```

^ usually works, but sometimes the nixos type checker will yell at you, and then the solution is 

```nix
packages = [
    flexget
] ++ flexget.optional-dependencies.transmission
```
