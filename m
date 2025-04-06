From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minecraft-server: add ops option
Date: Sun, 06 Apr 2025 10:25:59 +0000
Message-ID: <356797.c2781351229@nixpkgs.nixlore.dev>
In-Reply-To: <356797@nixpkgs.nixlore.dev>
References: <356797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356797#issuecomment-2781351229
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It doesn't make sense to not add the ability to change the level of the op as well. E.g. this is what I have in a local module I use.

```nix
  opOpts = { name, config, ... }: {
    options = {
      name = mkOption {
        type = types.str;
        default = name;
        description = "name of the use to give op, defaults to the attribute name.";
      };
      level = mkOption {
        type = types.enum [ 1 2 3 4 ];
        description = "op-level to give the user";
      };
      uuid = mkOption {
        type = types.str;
        description = "the uuid4 of the user added";
      };
      bypassesPlayerLimit = mkOption {
        type = types.bool;
        default = false;
        description = "sets the bypassesplayerlimit";
      };
    };
  };
```
