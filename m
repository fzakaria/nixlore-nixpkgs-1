From: "LordMZTE" <LordMZTE@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lyra-cursors: init at 0-unstable-2021-12-04
Date: Sun, 27 Oct 2024 16:05:57 +0000
Message-ID: <308515.rc1818131762@nixpkgs.nixlore.dev>
In-Reply-To: <308515.rc1812135845@nixpkgs.nixlore.dev>
References: <308515@nixpkgs.nixlore.dev> <308515.rc1812135845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308515#discussion_r1818131762
X-GitHub-Login: LordMZTE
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

It would be a little much for a simple `substituteInPlace`, as that build script makes several other important changes, namely:
- Not dumping the build artifacts into a fixed output directory, but one that includes the theme name
- Adding a "Cursors" suffix to the theme name declared in `index.theme`, which appears to be convention with cursor themes to make them look distinct from icon themes
- Replacing the overcomplicated `find`-based solution to rendering the SVGs. This means we have a lot less Inkscape invocations and thus faster builds.

I see 3 options here:
- We include a custom patch that includes a boiled down version of these changes in the package
- We write a completely custom build script directly in the derivation, but this would get somewhat complicated.
- We fetch the patch from the fork as you suggested.

What would you suggest?
