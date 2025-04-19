From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove usage of deprecated apple_sdk frameworks
Date: Sat, 19 Apr 2025 16:22:49 +0000
Message-ID: <398707.c2816771179@nixpkgs.nixlore.dev>
In-Reply-To: <398707@nixpkgs.nixlore.dev>
References: <398707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398707#issuecomment-2816771179
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks so much for working on this! The vast majority of the diff looks good at a glance. I think I have `stdenv.mkDerivation` correctly filtering out Darwin stubs, so I will try to see if I can assess how close to “morally zero rebuilds” this is in a few hours.

Some notes:

1. This sets things like `libGL` to `stdenv` on Darwin. I’m not convinced that’s quite right – I think I’d prefer `apple-sdk` or `null`, though I could be convinced otherwise – but unfortunately, either of these will inevitably cause “rebuilds” from the new definition ending up in dependency lists. I’d prefer to omit that for now and we can handle it in a separate PR. The fewer manual things like that that are hard to automatically check, the easier it is to gain assurance in the process here.

1. There are a fair few stubs this doesn’t catch, like `libobjc`. Ideally this would cover everything that uses `pkgs/os-specific/darwin/apple-sdk/mk-stub.nix`. However, the remaining cases are few enough that we can handle them manually, so it’s not a blocker.

1. It makes me happy when automated treewide commits contain a command to reproduce their diff in the commit message. I remember you saying there’s manual work involved in this, though; are the manual parts cleanly separable into their own commit or PR (i.e. the automated stuff alone won’t break eval by itself), or is that not really feasible? I don’t think we need to block on this, though, as long as I can get the automated validation method giving us good results.

1. `buildInputs = [ ] ++ …Darwin stuff…;` turns into `buildInputs = [ ];`, but `buildInputs = …Darwin stuff…;` gets removed entirely. Thankfully, `stdenv.mkDerivation` normalizes this, so it doesn’t affect rebuilds, but it’d be nice if the script could automatically trim definitions that it makes unconditionally empty.
 
1. Not sure what’s going on here; I guess it relates to the split‐out `libAppleWM` PR:

   ```diff
   @@ -12602,8 +12048,7 @@ with pkgs;
          # so as not to have the newly bound xorg items already in scope,  which would
          # have created a cycle.
          overrides = lib.callPackageWith __splicedPackages ../servers/x11/xorg/overrides.nix {
   -        inherit (darwin.apple_sdk.frameworks) ApplicationServices Carbon Cocoa;
   -        inherit (darwin.apple_sdk.libs) Xplugin;
   +        inherit (darwin.apple_sdk.frameworks) ApplicationServices;
            inherit (buildPackages.darwin) bootstrap_cmds;
            udev = if stdenv.hostPlatform.isLinux then udev else null;
            libdrm = if stdenv.hostPlatform.isLinux then libdrm else null;
   ```

   It applies to `vengi-tools` as well.

1. This is a total nit, but sometimes we end up with

   ```
   foo = callPackage … {
   };
   ```

   which I don’t love, formatting‐wise. That stuff should mostly get automatically moved to `pkgs/by-name` at a later date anyway though, so it’s not a blocker. Still, perhaps it’d be easy to regex away?

1. The commit message should be `treewide: …`.
