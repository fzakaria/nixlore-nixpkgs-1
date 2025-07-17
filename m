From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/ddclient: generic secrets
Date: Thu, 17 Jul 2025 20:31:46 +0000
Message-ID: <423898.rc2214234215@nixpkgs.nixlore.dev>
In-Reply-To: <423898.rc2204027976@nixpkgs.nixlore.dev>
References: <423898@nixpkgs.nixlore.dev> <423898.rc2204027976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423898#discussion_r2214234215
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ddclient.nix b/nixos/modules/services/networking/ddclient.nix
> @@ -126,6 +134,16 @@ in
> [...]
>  
> +      secretsFile = lib.mkOption {
> +        default = null;
> +        type = nullOr str;
> +        description = ''
> +          A file containing the secrets for the dynamic DNS provider.
> +          This file should contain lines of valid secrets in the format specified by the ddclient documentation.
> +          If this option is set, it overrides the `passwordFile` option.

> I like the assertion, but shouldn't then also be there an assertion for passwordFile/the protocol being nslookup?

Yes, I think you're right. But that's a bit "off topic" for this PR. If you'd like to add it, please do so in a separate commit (can be in same PR).

> Also, would I use this here https://ryantm.github.io/nixpkgs/functions/library/asserts/? I've never done asserts in nix so far.

That's a different kind of assert. NixOS (the module system) has its own assertions, e.g.

```
{ config, lib, pkgs, ... }:

let
  cfg = config.services.ddclient;
in
{
  options = {
    ...
  };

  config = {
    ...
    assertions = [
      { assertion = !lib.and (cfg.passwordFile != "") (cfg.secretsFile != "");
        message = "Use max one of passwordFile and secretsFile, not both";
      }
    ];
  };
}
```
