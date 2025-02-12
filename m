From: "osbm" <osbm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix.settings.system-features cannot be appended to while keeping the default values
Date: Wed, 12 Feb 2025 16:38:17 +0000
Message-ID: <379764.c2654267054@nixpkgs.nixlore.dev>
In-Reply-To: <379764@nixpkgs.nixlore.dev>
References: <379764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/379764#issuecomment-2654267054
X-GitHub-Login: osbm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the wrong syntax. I am still getting the same error tho:

```
$ nix eval .#nixosConfigurations.ymir.config.nix.settings.system-features
error:
       … while calling the 'seq' builtin
         at /nix/store/zbvf6xwri9kvf42xl3vai3mx8jry6ax8-source/lib/modules.nix:334:18:
          333|         options = checked options;
          334|         config = checked (removeAttrs config [ "_module" ]);
             |                  ^
          335|         _module = checked (config._module);

       … while evaluating a branch condition
         at /nix/store/zbvf6xwri9kvf42xl3vai3mx8jry6ax8-source/lib/modules.nix:273:9:
          272|       checkUnmatched =
          273|         if config._module.check && config._module.freeformType == null && merged.unmatchedDefns != [] then
             |         ^
          274|           let

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: undefined variable 'nix'
       at /nix/store/drcn5x9d9f6wnmcqfr0d60n1ygvz23gh-source/hosts/ymir/configuration.nix:53:47:
           52|   # nix.settings.system-features = ["nixos-test" "benchmark" "big-parallel" "kvm" "gpu" "nvidia-gpu" "opengl" "cuda"];
           53|   nix.settings.system-features = lib.mkForce (nix.settings.system-features ++ [ "custom-feature" ]);
             |                                               ^
           54|
```

I guess this is because this nix attribute set lives inside config variable. So then i try:

```
  nix.settings.system-features = lib.mkForce (config.nix.settings.system-features ++ [ "custom-feature" ]);
```

But now this time i get an infinite recursion error.

```
error:
       … while calling the 'head' builtin
         at /nix/store/zbvf6xwri9kvf42xl3vai3mx8jry6ax8-source/lib/attrsets.nix:1574:11:
         1573|         || pred here (elemAt values 1) (head values) then
         1574|           head values
             |           ^
         1575|         else

       … while evaluating the attribute 'value'
         at /nix/store/zbvf6xwri9kvf42xl3vai3mx8jry6ax8-source/lib/modules.nix:853:9:
          852|     in warnDeprecation opt //
          853|       { value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |         ^
          854|         inherit (res.defsFinal') highestPrio;

       … while evaluating the option `nix.settings.system-features':

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: infinite recursion encountered
       at /nix/store/zbvf6xwri9kvf42xl3vai3mx8jry6ax8-source/lib/modules.nix:853:9:
          852|     in warnDeprecation opt //
          853|       { value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |         ^
          854|         inherit (res.defsFinal') highestPrio;
```

All i can think about is whenever we need to change this list programmatically, the best way is to just write an overlay to modify the original behavior. There is a great chance i am over-complicating this, as i am pretty inexperienced. 

For just one configuration, users can just hard-code their system-features list but, to resolve #380601, (and giving users a way to manipulate this list for their own purposes) i think we need a procedural way to add or remove items to this list.
