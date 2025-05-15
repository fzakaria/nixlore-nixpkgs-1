From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] stdenv.mkDerivation: warn when overriding version without also overriding src
Date: Thu, 15 May 2025 03:02:35 +0000
Message-ID: <406535.rc2090111998@nixpkgs.nixlore.dev>
In-Reply-To: <406535.rc2090104891@nixpkgs.nixlore.dev>
References: <406535@nixpkgs.nixlore.dev> <406535.rc2090104891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406535#discussion_r2090111998
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -87,7 +87,51 @@ let
> [...]
> +              let
> +                prev = f final;
> +                thisOverlay = overlay final prev;
> +                # warnForBadVersionOverride = (thisOverlay ? version && !(thisOverlay ? src));
> +                warnForBadVersionOverride = (
> +                  thisOverlay ? version
> +                  && !(thisOverlay ? src)
> +                  && args.src ? outputHash

Right.

So the logic for that was if `src` isn't a FOD, changes in `version` likely aren't going to affect `src` -- and if they do, it'll be done properly, e.g. `src = ./foo-${version}`.

Wait, hm. You're right, that would realistically only be the ideal case with `finalAttrs`, if it was `rec` then you'd still want to override just `src`. I'll change it.
