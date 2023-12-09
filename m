From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Opt-in for running `installCheckPhase` on cross builds
Date: Sat, 09 Dec 2023 10:40:46 +0000
Message-ID: <273110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273110
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not possible to run the `installCheckPhase` on cross-builds with `stdenv.buildPlatform.canExecute stdenv.hostPlatform` being `false`. However, in some cases that's still doable with `stdenv.hostPlatform.emulator buildPackages` (i.e. `"${stdenv.hostPlatform.emulator buildPackages} $out/bin/rg"`).

See for instance https://github.com/NixOS/nixpkgs/pull/271072.

The only workaround I found so far is something like

``` nix
{
  postInstall = ''
    export doInstallCheck=${toString (stdenv.hostPlatform.emulatorAvailable buildPackages)}
  '';
}
```

because whenever `doInstallCheck` gets passed to `mkDerivation` (also via `overrideAttrs`) it gets forcefully set to `false` if `! (stdenv.buildPlatform.canExecute stdenv.hostPlatform)`:

https://github.com/NixOS/nixpkgs/blob/515794d98d984d57ad781735127993b8c5043ebf/pkgs/stdenv/generic/make-derivation.nix#L220

I understand that we can't just drop the behavior in here because we have a lot of packages that simply set `doInstallCheck` to `true` without taking cross into account (and all of that would need to be fixed now). On the other hand I'd like to not throw away basic checks on whether the build output works fine just because of that.

Some thoughts on how to tackle that issue:

* (long-term) if we had a module-system for drvs, we could allow derivations where install-check also runs on cross to set e.g. `doInstallCheck = mkForce (stdenv.hostPlatform.emulatorAvailable buildPackages);`.
* Add a `forceDoInstallCheck` argument to `mkDerivation` (ugly IMHO, yet another attribute and just a hack to "simulate" our module-system)
* deprecate the current behavior of `doInstallCheck` and throw a warning if the value changes from `true` to `false` because of `canExecute` for a transition period.

Also, would you consider the workaround I provided above acceptable in these cases?

CC
* people who do far more work on cross building in nixpkgs: @alyssais @amjoseph-nixpkgs @Ericson2314 
* people from the nixpkgs architecture team because I'd be interested in their opinion: @DavHau @infinisil @roberth @tomberek @aakropotkin 

---
Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/273110
