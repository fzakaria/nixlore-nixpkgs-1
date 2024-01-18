From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.svgcairo: Set revision to null
Date: Thu, 18 Jan 2024 13:23:37 +0000
Message-ID: <281624.rc1457434596@nixpkgs.nixlore.dev>
In-Reply-To: <281624.patch.59c6dca8ca5b@nixpkgs.nixlore.dev>
References: <281624@nixpkgs.nixlore.dev> <281624.patch.59c6dca8ca5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281624#discussion_r1457434596
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1650,18 +1650,22 @@ self: super: {
> [...]
> -    # Remove when https://github.com/gtk2hs/svgcairo/pull/13 goes in.
> -    (fetchpatch {
> -      url = "https://github.com/dalpd/svgcairo/commit/d1e0d7ae04c1edca83d5b782e464524cdda6ae85.patch";
> -      sha256 = "1pq9ld9z67zsxj8vqjf82qwckcp69lvvnrjb7wsyb5jc6jaj3q0a";
> -    })
> -  ] super.svgcairo;
> +  svgcairo = overrideCabal (drv: {
> +    patches = [

```suggestion
    patches = drv.patches or [ ] ++ [
```
