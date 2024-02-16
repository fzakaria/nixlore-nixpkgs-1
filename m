From: "SystematicError" <SystematicError@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] vinegar: added segregrevert, mouselock patch for wine 9.2; vinegar 1.6.1 -> 1.7.3
Date: Fri, 16 Feb 2024 13:22:05 +0000
Message-ID: <289265.rc1492446765@nixpkgs.nixlore.dev>
In-Reply-To: <289265.patch.1c1537139301@nixpkgs.nixlore.dev>
References: <289265@nixpkgs.nixlore.dev> <289265.patch.1c1537139301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289265#discussion_r1492446765
X-GitHub-Login: SystematicError
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/vinegar/package.nix b/pkgs/by-name/vi/vinegar/package.nix
> @@ -8,22 +8,16 @@
> [...]
> -, wineWowPackages
> -, fetchpatch
> +, wine64Packages
>  }:
>  let
> -  # wine-staging doesn't support overrideAttrs for now
> -  wine = wineWowPackages.stagingFull.overrideDerivation (oldAttrs: {
> +  wine = wine64Packages.stable.overrideDerivation (oldAttrs: {

Why is wine64 being used instead of wineWow? wineWow provides 32 and 64 bit support whilst wine64 only provides support for 64 bit. Certain bits of Roblox still require 32 bit.

Also, the [vinegar wiki](https://vinegarhq.org/Home/faq.html#what-is-the-best-configuration) recommends using wine staging due to certain patches and features it provides.
