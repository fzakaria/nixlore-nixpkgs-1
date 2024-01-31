From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Add `types.attrTag`
Date: Wed, 31 Jan 2024 22:57:52 +0000
Message-ID: <284551.r1855015651@nixpkgs.nixlore.dev>
In-Reply-To: <284551@nixpkgs.nixlore.dev>
References: <284551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284551#pullrequestreview-1855015651
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is looking great! This really feels like a hole in the module system that nobody bothered filling until now.

There appears to be a problem when trying to build the manual with options of this type:

```nix
# configuration.nix
{ lib, ... }: {
  options.mine = lib.mkOption {
    type = lib.types.attrTag {
      a = lib.types.int;
    };
    description = "mine";
  };

  config.documentation.nixos.includeAllModules = true;
}
```

```
$ nix-build nixos --arg configuration ./configuration.nix -A config.system.build.manual.manual

       error: assertion '((opt)._type == "option")' failed

       at /home/tweagysil/src/nixpkgs/main/lib/types.nix:629:17:

          628|               builtins.addErrorContext "while checking that attrTag tag ${lib.strings.escapeNixIdentifier n} is an option with a type${inAttrPosSuffix args.tags n}" (
          629|                 assert opt._type == "option";
             |                 ^
          630|                 opt // {
```
