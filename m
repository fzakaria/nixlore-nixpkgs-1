From: "aloop" <aloop@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.network: ipv6 type, mkNetworkingOption and lib documentation
Date: Sat, 13 Jul 2024 21:40:41 +0000
Message-ID: <326765.c2227110107@nixpkgs.nixlore.dev>
In-Reply-To: <326765@nixpkgs.nixlore.dev>
References: <326765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326765#issuecomment-2227110107
X-GitHub-Login: aloop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your explanation, I wondered if avoiding double parsing was a reason. I don't suppose there is a reasonable way to memoize fromString?

I'm fine with nextAddress, firstAddress, etc. requiring the parsed address, that makes sense, and I don't think that should change. My concern was more from a module perspective. Say we have the following option defined for a module:

```nix
{ lib, ... }:
let
  inherit (lib) types mkOption;
in
{
  options.my.service = {
    bindAddresses = mkOption {
      type = types.listOf types.ipv6Addr;
    };
  };
}
```

From a user perspective, using this module:

```nix
{ lib, ... }:
{
  # Current approach
  my.service.bindAddresses = map lib.network.ipv6.fromString [ "::1/128" "fd00::1/64" ];

  # String approach
  my.service.bindAddresses = [ "::1/128" "fd00::1/64" ];
}
```

Granted, for those who know about the fromString function this doesn't seem much different, but for an average user this might be painful to discover. Maybe this could be remedied a bit by making sure that there are good examples for options where this type is utilized?

Your suggestion of creating another `ipv6AddrLike` type might be a decent middleground, although if i'm the only one with these concerns it's not worth your effort probably, I could always make my own custom type if I wanted to.
