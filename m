From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/profiles/base: support bcachefs
Date: Mon, 09 Dec 2024 13:10:12 +0000
Message-ID: <361461.c2527885032@nixpkgs.nixlore.dev>
In-Reply-To: <361461@nixpkgs.nixlore.dev>
References: <361461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361461#issuecomment-2527885032
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Test condition was updated to check the actual underlying kernel package:
> 
> ```
> nix-repl> pkgs.linuxPackages.kernel == pkgs.linuxPackages_6_6.kernel
> true
> 
> nix-repl> pkgs.linuxPackages == pkgs.linuxPackages_6_6              
> false
> ```
> 
> However, evaluating with [the current bcachefs ISO sample code](https://wiki.nixos.org/wiki/Bcachefs#Generate_bcachefs_enabled_installation_media) sans the explicit bcachefs enablement is still causing error:
> 
> ```
>        … while evaluating 'config.boot.kernelPackages' to select 'kernel' on it
>          at /nix/store/py8fn4zjmy5fmfrchrml4rljs0wjngvm-source/nixos/modules/profiles/base.nix:51:19:
>            50|     # when bcachefs module no longer defaults to latest kernel
>            51|     lib.optional (config.boot.kernelPackages.kernel == pkgs.linuxPackages_latest.kernel) "bcachefs" ++
>              |                   ^
>            52|     lib.optional (lib.meta.availableOn pkgs.stdenv.hostPlatform config.boot.zfs.package) "zfs";
> 
>        … from call site
>          at /nix/store/py8fn4zjmy5fmfrchrml4rljs0wjngvm-source/nixos/modules/profiles/base.nix:51:19:
>            50|     # when bcachefs module no longer defaults to latest kernel
>            51|     lib.optional (config.boot.kernelPackages.kernel == pkgs.linuxPackages_latest.kernel) "bcachefs" ++
>              |                   ^
>            52|     lib.optional (lib.meta.availableOn pkgs.stdenv.hostPlatform config.boot.zfs.package) "zfs";
> 
>        … while calling anonymous lambda
>          at /nix/store/py8fn4zjmy5fmfrchrml4rljs0wjngvm-source/lib/attrsets.nix:1204:18:
>          1203|         mapAttrs
>          1204|           (name: value:
>              |                  ^
>          1205|             if isAttrs value && cond value
> 
>        … from call site
>          at /nix/store/py8fn4zjmy5fmfrchrml4rljs0wjngvm-source/lib/attrsets.nix:1207:18:
>          1206|             then recurse (path ++ [ name ]) value
>          1207|             else f (path ++ [ name ]) value);
>              |                  ^
>          1208|     in
> 
>        … while calling anonymous lambda
>          at /nix/store/py8fn4zjmy5fmfrchrml4rljs0wjngvm-source/lib/modules.nix:254:72:
>           253|           # For definitions that have an associated option
>           254|           declaredConfig = mapAttrsRecursiveCond (v: ! isOption v) (_: v: v.value) options;
>              |                                                                        ^
>           255|
> 
>        … while evaluating the attribute 'value'
>          at /nix/store/py8fn4zjmy5fmfrchrml4rljs0wjngvm-source/lib/modules.nix:816:9:
>           815|     in warnDeprecation opt //
>           816|       { value = addErrorContext "while evaluating the option `${showOption loc}':" value;
>              |         ^
>           817|         inherit (res.defsFinal') highestPrio;
> 
>        error: infinite recursion encountered
>        at /nix/store/py8fn4zjmy5fmfrchrml4rljs0wjngvm-source/lib/modules.nix:816:9:
>           815|     in warnDeprecation opt //
>           816|       { value = addErrorContext "while evaluating the option `${showOption loc}':" value;
>              |         ^
>           817|         inherit (res.defsFinal') highestPrio;
> ```

If you build an image with bcache support based on the installer profile, you can disable zfs like this:

```
# take from: cd-dvd/installation-cd-minimal-new-kernel-no-zfs.nix
{
  imports = [ ./installation-cd-minimal-new-kernel.nix ]; 
 
  boot.supportedFilesystems.zfs = lib.mkForce false;
} 
```

Or enable zfsUnstable (which supports a kernel also supported by bcachefs.
However this is not something we can solve in the bcachefs module.
There exist constellations which support both zfs and bcachefs (we have that https://github.com/nix-community/nixos-images). Therefore we should not disable zfs in the bcachefs module.
