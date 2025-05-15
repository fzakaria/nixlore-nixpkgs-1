From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] stdenv.mkDerivation: warn when overriding version without also overriding src
Date: Thu, 15 May 2025 06:03:25 +0000
Message-ID: <406535.rc2090342378@nixpkgs.nixlore.dev>
In-Reply-To: <406535.patch.77493367043c@nixpkgs.nixlore.dev>
References: <406535@nixpkgs.nixlore.dev> <406535.patch.77493367043c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406535#discussion_r2090342378
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -87,7 +87,46 @@ let
> [...]
> +              final:
> +              let
> +                prev = f final;
> +                thisOverlay = overlay final prev;
> +                warnForBadVersionOverride = (
> +                  thisOverlay ? version
> +                  && !(thisOverlay ? src)
> +                  && !thisOverlay.__intentionallyOverridingVersion or false

Should I add parens for clarity, or is that just a me thing? (It's correct either way.)
```suggestion
                  && !(thisOverlay.__intentionallyOverridingVersion or false)
```
