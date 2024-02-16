From: "kashw2" <kashw2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] juce: enable extras (includes Projucer)
Date: Fri, 16 Feb 2024 01:03:38 +0000
Message-ID: <288898.rc1491842231@nixpkgs.nixlore.dev>
In-Reply-To: <288898.patch.41dd3cca21e1@nixpkgs.nixlore.dev>
References: <288898@nixpkgs.nixlore.dev> <288898.patch.41dd3cca21e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288898#discussion_r1491842231
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -5755,7 +5755,7 @@ with pkgs;
>  
>    joystickwake = callPackage ../tools/games/joystickwake { };
>  
> -  juce = callPackage ../development/misc/juce {
> +  juce = callPackage ../by-name/ju/juce/package.nix {

As part of [RFC0140](https://github.com/NixOS/rfcs/blob/master/rfcs/0140-simple-package-paths.md) we no longer require a definition in `all-packages.nix`. We can remove the `juce` definition and declaration here.

To confirm this is working you should be able to run `nix-build -A juce` without issue.
