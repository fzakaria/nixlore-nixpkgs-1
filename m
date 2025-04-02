From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/modules: export `class` inside `specialArgs`
Date: Wed, 02 Apr 2025 13:23:04 +0000
Message-ID: <395141.c2772554336@nixpkgs.nixlore.dev>
In-Reply-To: <395141@nixpkgs.nixlore.dev>
References: <395141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395141#issuecomment-2772554336
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'd prefer `specialArgs` in this case, because it allows use in `imports`, and would expect someone to want to write conditional imports based on this knowledge. I don't think it needs to be overridable.

Agreed. I tried using specialArgs vs using _module.args. I think it was a bit redundant, but still worth to confirm.
_module.args.class leads to inifinite recursion, while specialArgs doesnt.

See below what i tried:
```nix
evalModules {
    class = "darwin";
    modules = [
      (
        { class, lib, ... }:
        {
          imports = lib.optionals (class == "nixos") [
            {
              options = {
                test = mkOption {
                  default = 1;
                };
              };
            }
          ];
        }
      )
    ];
  };
```

cc @Enzime Is this something you'd had in mind? Should i push my changes to use specialArgs to your PR?
