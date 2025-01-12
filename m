From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages: fix build of miso/reflex deps
Date: Sun, 12 Jan 2025 20:20:58 +0000
Message-ID: <373056.rc1912529447@nixpkgs.nixlore.dev>
In-Reply-To: <373056.patch.aa12f819f233@nixpkgs.nixlore.dev>
References: <373056@nixpkgs.nixlore.dev> <373056.patch.aa12f819f233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373056#discussion_r1912529447
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1854,8 +1854,13 @@ self: super: {
> [...]
>  
> -  # 2022-06-19: Disable checks because of https://github.com/reflex-frp/reflex/issues/475
> -  reflex = doJailbreak (dontCheck super.reflex);
> +  reflex = lib.pipe super.reflex [
> +    doJailbreak
> +    # Until hackage release has https://github.com/reflex-frp/reflex/pull/517
> +    (overrideCabal (drv: {
> +      postPatch = "sed -i 's/Data.Witherable/Witherable/' src/Data/*.hs src/Reflex/*.hs src/Reflex/Spider/*.hs test/*.hs";

1. Make sure not discard any other `postPatch` changes elsewhere (hypothetic ones in this case).
2. Using `--replace-fail` is better here since it won't fail silently when the problem is fixed upstream.

This could be achieved like this (untested):

```suggestion
      postPatch = drv.postPatch or "" + ''
        substituteInPace src/Data/*.hs src/Reflex/*.hs src/Reflex/Spider/*.hs test/*.hs --replace-fail Data.Witherable Witherable
      ''
```
