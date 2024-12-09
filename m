From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/apparmor: policy activation tristate and policy path support
Date: Mon, 09 Dec 2024 00:36:04 +0000
Message-ID: <356796.c2526551107@nixpkgs.nixlore.dev>
In-Reply-To: <356796@nixpkgs.nixlore.dev>
References: <356796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356796#issuecomment-2526551107
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The alternative is dropping the apply function and inlining it wherever the actual path is required. I did not do this because the previous module using apply.

I think this would end up being the cleaner solution here. Having so much logic in an `apply` is very messy, and in this case interferes with the module system collecting all of the failed assertions of a configuration rather than immediately failing on one

> I also figured it'd break peoples configs less hard if behavior stayed roughly similar (previously, you could query the policy path by using policy.profile to read).

But I'm not really all to sure about this. On one hand it's still possible if you are already defining that option as a path, but it could create issues if people were always relying on it existing. This PR is already introducing some serious breaking changes with the primary `enable` option being removed though, so I wouldn't worry *too* much; just do what you think will improve the API here

> Yeah okay this probably won't work. Seems i can't easily call isDefined on the submodule option unless i am missing something.

This does seem to be the case, but I think I have ~~one of my worst written~~ a very good workaround
```nix
import <nixpkgs/nixos> {
  configuration =
    { config, lib, ... }:
    let
      # Accessing submodule options when not defined results in an error thunk rather than a regular option object
      # We can emulate the behavior of `<option>.isDefined` by attempting to evaluate it instead 
      budgetIsDefined = value: (builtins.tryEval value).success;
    in
    {
      options.myOption = lib.mkOption {
        type = lib.types.attrsOf (
          lib.types.submodule {
            options = {
              # One undefined by default option
              bar = lib.mkOption {
                type = lib.types.str;
              };

              # Nullable option
              baz = lib.mkOption {
                type = lib.types.nullOr lib.types.path;
                default = null;
              };
            };
          }
        );
        default = { };
      };

      config = {
        assertions = lib.mapAttrsToList (name: value: {
          assertion = lib.xor (budgetIsDefined value.bar) (value.baz != null);
          message = "only `myOption.${name}.bar` or `myOption.${name}.baz` may be defined";
        }) config.myOption;

        myOption.foo = { };
      };
    };
}
```
