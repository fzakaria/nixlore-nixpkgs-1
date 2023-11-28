From: "lamarios" <lamarios@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] auto-epp: init at 1.2.1
Date: Tue, 28 Nov 2023 04:13:56 +0000
Message-ID: <261378.c1829043022@nixpkgs.nixlore.dev>
In-Reply-To: <261378@nixpkgs.nixlore.dev>
References: <261378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261378#issuecomment-1829043022
X-GitHub-Login: lamarios
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Result of `nixpkgs-review pr 261378` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)
> 2 packages blacklisted:
> 
>     * nixos-install-tools
> 
>     * tests.nixos-functions.nixos-test
> 
> 
> 1 package built:
> 
>     * auto-epp
> 
> 
> I also built the manual with `nix build github:nixos/nixpkgs/refs/pull/261378/head#htmlDocs.nixosManual`. Couple of nits, yet to test building the module.

After committing the suggestions, there's an issue with build manual:
```
    3| let
       >             4|   cfg = config.services.auto-epp;
       >              |         ^
       >             5|   format = pkgs.formats.ini {};
       > Cacheable portion of option doc build failed.
       > Usually this means that an option attribute that ends up in documentation (eg `default` or `description`) depends on the restricted module arguments `config` or `pkgs`.

```

Looks like we can't use config.xxx in the docs. Should we hardcode the url to point to the github repo instead ?
