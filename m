From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgs/top-level: make package sets composable (reapply)
Date: Tue, 04 Feb 2025 16:40:20 +0000
Message-ID: <376988.c2634507923@nixpkgs.nixlore.dev>
In-Reply-To: <376988@nixpkgs.nixlore.dev>
References: <376988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376988#issuecomment-2634507923
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't think anyone really used the interface in a way that this commit broke: By passing **elaborated systems intentionally**

To chime in with an out-of-tree example where this PR has tripped us up:

In nixvim, our modules are sometimes used via a `programs.nixvim` submodule-option of a "host" configuration (nixos, home-manager, or nix-darwin). When this is done we attempt to inherit the platforms from the host configuration's `pkgs.stdenv` so that our users do not need to re-define their platforms multiple times.

This is done [here](https://github.com/nix-community/nixvim/blob/6288354d43ada972480cbd10dc7102637eeafc1e/wrappers/_shared.nix#L34-L46):
```nix
# FIXME: buildPlatform can't use mkOptionDefault because it already defaults to hostPlatform
buildPlatformPrio = (lib.mkOptionDefault null).priority - 1;

nixpkgsModule =
  { config, ... }:
  {
    nixpkgs = {
      # Inherit platform spec
      hostPlatform = lib.mkOptionDefault pkgs.stdenv.hostPlatform;
      buildPlatform = lib.mkOverride buildPlatformPrio pkgs.stdenv.buildPlatform;
    };
  };
```

Reading through the motivation for this PR, it sounds like what we're doing is **incorrect**, because some parts of the elaborated platform **should not** be manually defined:

> The composability of nixpkgs depends on not passing elaborated systems into `localSystem` and `crossSystem`. Once you pass in an elaborated system, you can't use any of the package sets like `pkgsStatic` anymore. This is due to how `lib.systems.elaborate` works - it can't handle arbitrary fields properly when overriding and will return garbage, i.e. certain fields out of sync. For example, you can quickly end up with `libc == musl`, but `isMusl == false` etc.

Therefore, a fully-elaborated platform should not be assigned to `hostPlatform` or `buildPlatform`?

I guess in our case we should just inherit the platform's `system` string. It just feels odd that these options existed in a form that appeared _intended_ to accept an elaborated platform, but now we're saying they should only be assigned a simple platform string.
