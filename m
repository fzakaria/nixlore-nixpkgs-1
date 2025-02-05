From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lib/modules: freeform values cant be assigned from options
Date: Wed, 05 Feb 2025 05:07:12 +0000
Message-ID: <379494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/379494
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assigning freeform from a value that is defined via options causes infinite recursion.  

If this is technically required I'd expect that to print a better error message.
Finding that bug costed my a while.

Infinite recursion
```nix
{ config, ... }:
{
  freeformType = types.attrsOf types.raw;

  options.foo = lib.mkOption {
    type = types.raw;
  };
  config.foo = "stuff";
  config.settings = config.foo;
}
```

While the other way around works just fine
```nix
{ config, ... }:
{
  freeformType = types.attrsOf types.raw;

  options.foo = lib.mkOption {
    type = types.raw;
  };
  config.foo = config.settings;
  config.settings = "setting";
  }
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/379494
