From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Remove top level `with lib;` and `with import ...` in `pkgs/top-level/`
Date: Mon, 11 Mar 2024 22:01:54 +0000
Message-ID: <293835.rc1520480247@nixpkgs.nixlore.dev>
In-Reply-To: <293835.rc1520432767@nixpkgs.nixlore.dev>
References: <293835@nixpkgs.nixlore.dev> <293835.rc1520432767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293835#discussion_r1520480247
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/kodi-packages.nix b/pkgs/top-level/kodi-packages.nix
> @@ -34,170 +23,186 @@ let self = rec {
>      in
>        unique (modules ++ concatLists (catAttrs "requiredKodiAddons" modules));
>  
> -  # package update scripts
> +  self = {

I don't believe it is...

1. `kodi` comes from line 1 in both diffs.
2. It's bound into the attrset at line 16 left, line 31 right.
3. The same `kodi` is still bound into `hasKodiAddon` and `toKodiAddon`.

Unless there's some subtlety about recursive attrsets that I'm failing to understand, I _think_ it all checks out. Maybe something about the `callPackage` definition and splicing?

I can definitely put the `rec` back: I'm more interested in learning what's missing in my mental model than I am about this particular change being one way or another.
