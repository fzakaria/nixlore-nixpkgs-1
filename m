From: "commiterate" <commiterate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amazon-cloudwatch-agent: let users specify configuration file paths
Date: Fri, 29 Nov 2024 19:38:44 +0000
Message-ID: <358559.c2508478484@nixpkgs.nixlore.dev>
In-Reply-To: <358559@nixpkgs.nixlore.dev>
References: <358559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358559#issuecomment-2508478484
X-GitHub-Login: commiterate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess the other option is to do:

```nix
{
  lib,
  pkgs,
  config,
  ...
}:
let
  cfg = config.services.amazon-cloudwatch-agent;

  jsonFormat = pkgs.formats.json { };

  configurationFile =
    if (builtins.typeOf configuration == "path") then
      cfg.configuration
    else
      (jsonFormat.generate "amazon-cloudwatch-agent.json" cfg.configuration);

  # ...
in
{
  options.services.amazon-cloudwatch-agent = {
    configuration = lib.mkOption {
      type = lib.types.oneOf [
        lib.types.path
        jsonFormat.type
      ];
      default = { };
    };
  };
}
```

Not actually sure if there's another module that does this. Didn't see one from a cursory search.

https://github.com/search?q=repo%3ANixOS%2Fnixpkgs+oneOf+path+json+path%3A%2F%5Enixos%5C%2Fmodules%5C%2Fservices%5C%2F%2F&type=code

This isn't as nice IMO because the `example` option in the `lib.mkOption` function would only be one of the values, so the documentation won't have examples of both types.

It also gets messy in the future if the configuration format is in some transitional period. Fluent Bit has this problem since they have a legacy classic `.conf` format (this is custom) as well as the current YAML format. Having a type like `configuration: jsonFormat.type | yamlFormat.type` might make it impossible to know which attribute set serializer to use without some type discriminator (might be another field like `configurationFormat`).

Separating out each type a configuration might be (path, JSON, YAML, TOML) is probably going to be better on a documentation and dispatch level.

The most spartan approach would be to just drop any quality of life module options that serialize attribute sets and only support paths. That way, people need to supply their own derivations that produce a configuration file. This feels a bit heavy handed though and isn't the way most modules are designed.
