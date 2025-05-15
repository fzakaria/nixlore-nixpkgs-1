From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] stdenv.mkDerivation: warn when overriding version without also overriding src
Date: Thu, 15 May 2025 02:30:37 +0000
Message-ID: <406535.rc2090087583@nixpkgs.nixlore.dev>
In-Reply-To: <406535.patch.77493367043c@nixpkgs.nixlore.dev>
References: <406535@nixpkgs.nixlore.dev> <406535.patch.77493367043c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406535#discussion_r2090087583
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -87,7 +87,51 @@ let
> [...]
> +                # warnForBadVersionOverride = (thisOverlay ? version && !(thisOverlay ? src));
> +                warnForBadVersionOverride = (
> +                  thisOverlay ? version
> +                  && !(thisOverlay ? src)
> +                  && args.src ? outputHash
> +                  && !(
> +                    thisOverlay ? __intentionallyOverridingVersion
> +                    && thisOverlay.__intentionallyOverridingVersion == true

This can just be `thisOverlay.__intentionallyOverridingVersion or false`, right?
