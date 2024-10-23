From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lyra-cursors: init at 0-unstable-2021-12-04
Date: Wed, 23 Oct 2024 08:08:27 +0000
Message-ID: <308515.rc1812135845@nixpkgs.nixlore.dev>
In-Reply-To: <308515.patch.aadaa13a0ec0@nixpkgs.nixlore.dev>
References: <308515@nixpkgs.nixlore.dev> <308515.patch.aadaa13a0ec0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308515#discussion_r1812135845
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

Could we simply `substituteInPlace` the build script ourselves? It seems like the main change we need here is just to use `$1` for the theme name, and it would feel better to me than relying on a downstream that makes a bunch of changes to the build script. However, if those other changes are important then this may be okay. In that case, it may be better to `fetchpatch2` the commit URL (`https://github.com/KiranWells/Lyra-Cursors/commit/2735acb37a51792388497c666cc28370660217cb.patch?full_index=1`) and apply it directly to the source, rather than using a separate derivation like this.
