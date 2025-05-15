From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] stdenv.mkDerivation: warn when overriding version without also overriding src
Date: Thu, 15 May 2025 04:23:02 +0000
Message-ID: <406535.rc2090205537@nixpkgs.nixlore.dev>
In-Reply-To: <406535.rc2090104891@nixpkgs.nixlore.dev>
References: <406535@nixpkgs.nixlore.dev> <406535.rc2090104891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406535#discussion_r2090205537
X-GitHub-Login: ElvishJerricco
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

Yea that does make sense. The thing it made me think of is this _incredibly strange_ thing we do with edk2: https://github.com/NixOS/nixpkgs/blob/49ee76a57b4392fc51c34829bbb0f9ed944bbb30/pkgs/by-name/ed/edk2/package.nix#L35-L49

But more generally, scenarios where `src` is a wrapper around an FOD that adds some kind of processing. (In edk2's case, I think it could probably be a `patchPhase` thing but that's beside the point).

But yea also good point about the fact that things that aren't even wrappers around FODs would have to be using `finalAttrs` for it to be ok to only override version.
