From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] stevenblack-blocklist: add ipv6 support
Date: Tue, 21 Jan 2025 22:07:09 +0000
Message-ID: <374656.r2565789111@nixpkgs.nixlore.dev>
In-Reply-To: <374656@nixpkgs.nixlore.dev>
References: <374656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374656#pullrequestreview-2565789111
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

When I review code, I tend to try and think about how I would write a certain piece of code, and if what I am writing and seeing aligns well with other code I have viewed in said repository. Apologies in advance for my nitpicking but I'm still a bit on the fence about some of the things here.

I'm not really sure that we need a separate package entirely for the IPv6 hostfiles. This could be something that's part of the original package as a "feature-flag" opt-in, and could be overriden within the module upon request. Something akin to what I'll minimally type out below is what I would consider closer to what I see in Nixpkgs already, and a better choice rather than exposing a whole new package.
```nix
# pkgs/by-name/st/stevenblack/package.nix
{
  lib,
  stdenvNoCC,
  fetchFromGitHub,
  nix-update-script,

  enableIPv6 ? true, # or "withIPv6 ? true"
}:
...
```
```nix
# nixos/modules/config/stevenblack.nix
{
  config,
  lib,
  pkgs,
  ...
}:
{
  # [...omitted...]

  config = mkIf cfg.enable {
    networking.stevenblack.package = lib.mkIf cfg.enableIPv6 cfg.package.override { enableIPv6 = true; };

    # [...omitted...]
  };
}
```

An additional set of benefits to doing it this way would be that we can still support the `cfg.package` changing. With your current PR, if I wanted to "pin" the package via setting `networking.stevenblack.package = someOlderVersionOfTheDrv;`, I would subsequently be unable to make use of the `networking.stevenblack.enableIPv6` flag, since your current code prioritizes the package and will not attempt to override it. The alternative way I have suggested would still allow for this behaviour.

On a different note, I'm also thinking that maybe we can enable IPv6 by default, just to match `networking.enableIPv6` also being default enabled. As adoption for IPv6 grows in the future, most people will probably expect it to just work without actively scouring the NixOS modules to enable every little flag. This would be a perfect choice for future compatibility, whilst still allowing the user to toggle it off should they want to save on closure size.

I'm not sure if these changes constitute adding a release-note, but if it's acceptable I think that should be added as well, just to note on the fact that enableIPv6 is an option now and that it's enabled by default, so that users are aware of such a change.
