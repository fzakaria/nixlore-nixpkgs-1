From: "spacekitteh" <spacekitteh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kanidm: add extraJsonFile option
Date: Fri, 14 Mar 2025 00:03:32 +0000
Message-ID: <376490.c2722961960@nixpkgs.nixlore.dev>
In-Reply-To: <376490@nixpkgs.nixlore.dev>
References: <376490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376490#issuecomment-2722961960
X-GitHub-Login: spacekitteh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to be causing a type error while looking at assertions re: oauth2 claim maps

```nix
       … from call site
         at /nix/store/sznkl4iwqvxprlg05fx24xx8bd8j7y6l-source/lib/attrsets.nix:1095:16:
         1094|     attrs:
         1095|     map (name: f name attrs.${name}) (attrNames attrs);
             |                ^
         1096|

       … while calling anonymous lambda
         at /nix/store/sznkl4iwqvxprlg05fx24xx8bd8j7y6l-source/nixos/modules/services/security/kanidm.nix:792:19:
          791|         flip mapAttrsToList (filterPresent cfg.provision.systems.oauth2) (
          792|           oauth2: oauth2Cfg:
             |                   ^
          793|           (optionals (cfg.provision.extraJsonFile == null) (

       … while evaluating one of the elements to concatenate
         at /nix/store/sznkl4iwqvxprlg05fx24xx8bd8j7y6l-source/nixos/modules/services/security/kanidm.nix:803:11:
          802|           ))
          803|           ++ concatLists (
             |           ^
          804|             flip mapAttrsToList oauth2Cfg.claimMaps (

       error: expected a list but found a set: { assertion = «thunk»; message = «thunk»; }
```
