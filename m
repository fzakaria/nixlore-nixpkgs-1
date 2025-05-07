From: "mapperfr" <mapperfr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: yabridgectl: could not find yabridge-host.exe
Date: Wed, 07 May 2025 11:47:53 +0000
Message-ID: <399465.c2858279621@nixpkgs.nixlore.dev>
In-Reply-To: <399465@nixpkgs.nixlore.dev>
References: <399465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/399465#issuecomment-2858279621
X-GitHub-Login: mapperfr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Coming back to this as I didn't grasp all your suggestions at first :)

I've updated nixpkgs (`nix flake update` followed by `nixos-rebuild switch`) and left only ` winePackages.yabridge` declared in `home.nix`.

Here's the output of `nix shell nixpkgs#nix-info -c nix-info -m`:
```  
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.26, NixOS, 25.05 (Warbler), 25.05.20250505.3730d8a`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `""`
 - nixpkgs: `not found`
```
_(Not sure why nixpkgs is considered as "not found", btw?)_

Now when running `yabridgectl sync` I have the following error:
```
Error: Could not find 'libyabridge-chainloader-vst2.so' through 'NIX_PROFILES' or '/home/jeremy/.local/share/yabridge/'. You can override the default search path using 'yabridgectl set --path=<path>'.
```
I ran `find /nix/store -name "libyabridge-chainloader-vst2.so"`, got a few dozens of answers and tried running `yabridgectl set --path=<>` with some of them (e.g. `yabridgectl set --path='/nix/store/0npfay0yiv57smdb4bg792ak5h73hami-yabridge-5.1.0/lib'`). I systematically got the following error message as output:
```
thread 'main' panicked at /build/yabridgectl-5.1.1-vendor/clap_builder-4.3.21/src/parser/matches/arg_matches.rs:181:17:
arg `path_auto`'s `ArgAction` should be one of `SetTrue`, `SetFalse` which should provide a default
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
```
Not sure where to go from here. Any suggestion would be greatly appreciated :)

Thanks!
