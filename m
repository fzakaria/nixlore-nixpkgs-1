From: "Azeirah" <Azeirah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] comfyui: init
Date: Tue, 03 Sep 2024 10:09:32 +0000
Message-ID: <268378.c2326129650@nixpkgs.nixlore.dev>
In-Reply-To: <268378@nixpkgs.nixlore.dev>
References: <268378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268378#issuecomment-2326129650
X-GitHub-Login: Azeirah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@adrian-gierakowski 

I've been able to run comfyui itself with both this package as well as the flake you mentioned, but I'm unable to get either to work with rocm. I do have llama.cpp running using their flake with rocm, so at the very least I know nix + rocm is possible. I do understand that llama.cpp uses rocm directly, and doesn't depend on pytorch however.

I'm still trying to get this to work with rocm, but it's difficult. The python311packages has a `torchWithRocm` package, but that package is marked as broken.

I can add `allowBroken`, but then I get another message stating that miopengemm is deprecated.

https://github.com/NixOS/nixpkgs/blob/3bd4ec61c237ff28573f44e848aae5111c624512/pkgs/development/python-modules/torch/default.nix#L210

@Madouura Do you have any suggestions for getting pytorch rocm to work with this project as-is?

```
$ sudo nixos-rebuild test --flake /etc/nixos#lb-workstation                                                                                                                                                    
warning: Git tree '/etc/nixos' is dirty
building the system configuration...
warning: Git tree '/etc/nixos' is dirty
error:
       … while calling the 'head' builtin

         at /nix/store/qmh8bas1qni03drm0lnjas2azh7h87cn-source/lib/attrsets.nix:1575:11:

         1574|         || pred here (elemAt values 1) (head values) then
         1575|           head values
             |           ^
         1576|         else

       … while evaluating the attribute 'value'

         at /nix/store/qmh8bas1qni03drm0lnjas2azh7h87cn-source/lib/modules.nix:821:9:

          820|     in warnDeprecation opt //
          821|       { value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |         ^
          822|         inherit (res.defsFinal') highestPrio;

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: 'miopengemm' has been deprecated.
       It is still available for some time as part of rocmPackages_5.
```

What confuses me is that I think this set-up _is_ using rocmPackages_5, right? In rocmPackages/5/ there is a miopengemm folder, in rocmPackages/6/ there is not. So I think this error comes from somehow using rocmPackages/6?

I don't quite understand if the path in nixpkgs `/pkgs/development/python-modules/` == `python311Packages`. Where does python311Packages come from in nixpkgs? Because the `/pkgs/development/python-modules/torch/default.nix` clearly states it's using rocmPackages_5, not rocmPackages_6, so I assume python311Packages does _not_ resolve to this file?

https://github.com/NixOS/nixpkgs/blob/3bd4ec61c237ff28573f44e848aae5111c624512/pkgs/development/python-modules/torch/default.nix#L85
