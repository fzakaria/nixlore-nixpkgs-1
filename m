From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: style guide for use of `with`
Date: Sat, 23 Mar 2024 11:08:55 +0000
Message-ID: <292468.c2016454242@nixpkgs.nixlore.dev>
In-Reply-To: <292468@nixpkgs.nixlore.dev>
References: <292468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292468#issuecomment-2016454242
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've finally found a good example: `version` can come from both `lib` and the derivation itself.

This has now reared its head in an actual package (see https://github.com/NixOS/nixpkgs/pull/298316/files) where someone converted the `mkDerivation` call to use the fixed-point parameter (`mkDerivation (final: { ... })`), but missed changing one of the references to `version` within `meta`:

```nix
  meta = with lib; {
    changelog = "https://gitlab.archlinux.org/pacman/pacman/-/raw/v${version}/NEWS";
  };
```

 which in turn broke the changelog. No eval error, because `version` easily came from `lib`.

For another example where this would cause further issues, `version` is an input for `meta.platforms` [in `citrix-workspace`](https://github.com/NixOS/nixpkgs/blob/de70648e0781aadc2bf00ab9046bdabf64d40a42/pkgs/applications/networking/remote/citrix-workspace/generic.nix#L240):

```nix
  meta = with lib; {
    platforms = [ "x86_64-linux" ] ++ optional (versionOlder version "24") "i686-linux";
  };
```

In other words, were this converted to use the fixed-point parameter, and someone missed a spot to use said param, this would break `meta.platforms` (!)

And to someone unaware of the scoping rules of `with`, they may easily miss that `version` is not meant to come from `lib`, nor will the LSP or even nix itself warn them of this.

Perhaps it's time to put the footgun down and get rid of `meta = with lib;` too.
