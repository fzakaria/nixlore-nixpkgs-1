From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Module system `types.attrTag` shadows `name` argument for inner submodules
Date: Fri, 01 Nov 2024 13:18:53 +0000
Message-ID: <351888.c2451859135@nixpkgs.nixlore.dev>
In-Reply-To: <351888@nixpkgs.nixlore.dev>
References: <351888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/351888#issuecomment-2451859135
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`last loc` was always a bit of a hack imo.

> #344216

Specifically this, I would think:

> `itemTypeFunction = name: submoduleWith { modules = f name; specialArgs = g name; };`

So you'd be able to write

```nix
type = attrsWith {
  itemTypeFunction = name:
    attrTag {
      foo = mkOption {
        type = submoduleWith {
          # This seems like a good idea, but not strictly necessary as long as all usages or in `modules` below...
          specialArgs.name = name;
          modules = [
            { # ... because you could just use name directly here
              options.myName = mkOption { default = name; };
            }
          ];
        };
      };
    };
};
```

I think this is a good strategy. It just depends on having an `attrsWith` function to extend. Unfortunately the first commit of #344216 does too much. Otherwise, I'd merge that commit right away.
