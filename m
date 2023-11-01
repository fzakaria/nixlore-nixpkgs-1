From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: fix make unit failed when unit too large
Date: Wed, 01 Nov 2023 13:24:38 +0000
Message-ID: <263555.c1788952351@nixpkgs.nixlore.dev>
In-Reply-To: <263555@nixpkgs.nixlore.dev>
References: <263555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263555#issuecomment-1788952351
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I apply the PR it fails for me as:

```
$ nix build --no-link -f nixos system --keep-going
error:
       … while calling the 'head' builtin

         at /home/slyfox/dev/git/nixpkgs-master/lib/attrsets.nix:850:11:

          849|         || pred here (elemAt values 1) (head values) then
          850|           head values
             |           ^
          851|         else

       … while evaluating the attribute 'value'

         at /home/slyfox/dev/git/nixpkgs-master/lib/modules.nix:807:9:

          806|     in warnDeprecation opt //
          807|       { value = builtins.addErrorContext "while evaluating the option `${showOption loc}':" value;
             |         ^
          808|         inherit (res.defsFinal') highestPrio;

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: undefined variable 'text'

       at /home/slyfox/dev/git/nixpkgs-master/nixos/lib/systemd-lib.nix:28:38:

           27|           inherit (unit) text;
           28|           passAsFile = lib.optional (text != null) "text";
             |                                      ^
           29|         }
```

**UPDATE**, I think it fails on a different unit now. It's related to `networkd` configuration. Claims to fail on `  … while evaluating attribute 'passAsFile' of derivation 'unit-10-wl0.link'`, which is configured as:

```nix
  ...
  # systemd-networkd and it's config
  systemd.network.enable = true;
  systemd.network.links."10-wl0" = {
    matchConfig.MACAddress = "aa:aa:aa:aa:aa:aa";
    linkConfig.Name = "wl0";
  };
  systemd.network.networks."11-wl0" = {
    matchConfig.MACAddress = "aa:aa:aa:aa:aa:aa";
    networkConfig.Address = "192.168.1.1/24";
    networkConfig.Gateway = "192.168.1.2";

    networkConfig.IPv6AcceptRA = true;
    networkConfig.IPv6PrivacyExtensions = true;

    networkConfig.DNSOverTLS = "no";
  };
  ...
```
