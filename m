From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/54] cmake: 3.31.7 -> 4.1.1
Date: Thu, 09 Oct 2025 14:22:55 +0000
Message-ID: <394444.c3386126169@nixpkgs.nixlore.dev>
In-Reply-To: <394444@nixpkgs.nixlore.dev>
References: <394444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394444#issuecomment-3386126169
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We shouldn't ship EOL software in our stable 25.11 release. Completely removing cmake 3 makes sense in that context.

> Also, if it's easy to pin, why wasn't this done to begin with?

This is not what @K900 said. The claim was "fixes are *as easy as* pinning", not pinning supposedly being easier. I am inclined to agree: Anyone can pass `"-DCMAKE_POLICY_VERSION_MINIMUM=3.10" ` in an overlay for a temporary fix:

```nix
{ lib }:
{
  nixpkgs.overlays = [
    (
      final: prev:
      let
        broken_pkgs = {
          # whatever is broken goes here
          inherit (prev) trlib hpipm;
        };
      in
      lib.mapAttrs (
        n: pkg:
        pkg.overrideAttrs (old: {
          cmakeFlags = old.cmakeFlags or [ ] ++ [ "-DCMAKE_POLICY_VERSION_MINIMUM=3.10" ];
        })
      ) broken_pkgs
    )
  ];
}
```

This is not overly complex for a local fix, and doing fix PRs is not exactly hard either. Many of the people participating in https://github.com/NixOS/nixpkgs/issues/445447 are first contributors, for example.

Frankly, it is the same 5-10 people running staging all the time. It is unreasonable to expect these people to fix everything by themselves. The solution can not be to pin old things that won't receive updates. As long as not more people are willing to help out with staging, then breaking and fixing later is the only way. Quite some of the packages being fixed here already had newer releases, but the respective maintainers never opened PRs for those. The blame for new updates breaking old software should not be on the people performing these new updates, but rather with the people refusing to acknowledge these problems and add updates accordingly *before* a hard break becomes necessary. The cmake 4 update was no surprise, this PR was lengthily discussed and open as a draft for half a year.

> one-line patches are being obstructed with code review.

This is because `"-DCMAKE_POLICY_VERSION_MINIMUM=3.5"` is not the pattern we should be doing to unbreak these from nixpkgs side. This CLI flag runs the risk of later *downgrading* the cmake min version as defined by upstreams, if upstream happens to be updating to some higher version than we are forcing by CLI flag. As i have said before, patches are preferable because they will start failing once upstream adjusts their cmake scripts. See also https://github.com/NixOS/nixpkgs/issues/445447.
