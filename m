From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] {firefox{,-beta,-devedition,-esr-128},floorp,librewolf}-unwrapped: make override work
Date: Sat, 16 Nov 2024 22:08:51 +0000
Message-ID: <356575.rc1845249277@nixpkgs.nixlore.dev>
In-Reply-To: <356575.patch.cfaf8f462768@nixpkgs.nixlore.dev>
References: <356575@nixpkgs.nixlore.dev> <356575.patch.cfaf8f462768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356575#discussion_r1845249277
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -14135,10 +14135,18 @@ with pkgs;
> [...]
>    buildMozillaMach = opts: callPackage (import ../applications/networking/browsers/firefox/common.nix opts) { };
>  
> -  firefox-unwrapped = callPackage ../applications/networking/browsers/firefox/packages/firefox.nix { };
> -  firefox-beta-unwrapped = callPackage ../applications/networking/browsers/firefox/packages/firefox-beta.nix { };
> -  firefox-devedition-unwrapped = callPackage ../applications/networking/browsers/firefox/packages/firefox-devedition.nix { };
> -  firefox-esr-128-unwrapped = callPackage ../applications/networking/browsers/firefox/packages/firefox-esr-128.nix { };
> +  firefox-unwrapped = import ../applications/networking/browsers/firefox/packages/firefox.nix {
> +    inherit stdenv  lib callPackage fetchurl nixosTests buildMozillaMach;

```suggestion
    inherit stdenv lib callPackage fetchurl nixosTests buildMozillaMach;
```
