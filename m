From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nh: coerce flake option to string
Date: Fri, 19 Apr 2024 18:49:57 +0000
Message-ID: <305004.c2067116395@nixpkgs.nixlore.dev>
In-Reply-To: <305004@nixpkgs.nixlore.dev>
References: <305004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305004#issuecomment-2067116395
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That is right, it will work, but there is no reason to silently fail when user provides path.

`FLAKE` variable is used as a path to a directory to the system configuration, which then will be used in `nh os switch` or similar commands. If `nh os switch` will silently use copied immutable configuration from `/nix/store`, a user that accidentally set up path as path, not string, will be confused as to why `nh os switch` doesn't see any changes in configuration:

```bash
$ grep flake modules/nh.nix
    flake = /etc/nixos;  # user didn't know it MUST be a string!
$ nh os switch
# because there is no argument after the word `switch`, nh will try to get configuration from
# $FLAKE variable. but $FLAKE points to /nix/store, which means it was just copied from /etc/nixos,
# and changes that user maid in `/etc/nixos` won't apply to previously copied copy in `/nix/store` to which
# $FLAKE now points. that means, `nh os switch` will not find any changes until a user specifies
# `/etc/nixos` explicitly as an argument
```

Even though this is how environment variables in nix usually work, users should not to have to know how `flake` option works under the hood. Providing a path type to this option should not lead to unexpected and invalid behavior, but instead, the provided value should be fixed or an error should be raised. I cannot come up with a scenario, where user would want `$FLAKE` to point to `/nix/store`.
