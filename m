From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lyra-cursors: init at 0-unstable-2021-12-04
Date: Wed, 20 Nov 2024 13:46:20 +0000
Message-ID: <308515.rc1850346127@nixpkgs.nixlore.dev>
In-Reply-To: <308515.rc1812135845@nixpkgs.nixlore.dev>
References: <308515@nixpkgs.nixlore.dev> <308515.rc1812135845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308515#discussion_r1850346127
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ly/lyra-cursors/package.nix b/pkgs/by-name/ly/lyra-cursors/package.nix
> @@ -0,0 +1,97 @@
> [...]
> +      let unknown = lib.subtractLists validStyles styles; in
> +      if (unknown != [ ]) then
> +        throw "Unknown style(s): ${lib.concatStringsSep " " unknown}"
> +      else styles;
> +
> +  # This is a buildscript from a fork of the upstream repository which addresses several issues
> +  # such as the fact that the style to build isn't hardcoded. We don't simply use this fork as
> +  # source, as the upstream repository is what we want to track.

If fetching the patch works I think i’d probably prefer that. Otherwise an alternate option simpler is just to use `fetchurl` to get `https://raw.githubusercontent.com/KiranWells/Lyra-Cursors/bf6ff46dd890f034bd75005136986cef242dda14/build.sh` in the build phase of the `lyra-cursors` derivation rather than having an entirely separate derivation just to `+x`.
