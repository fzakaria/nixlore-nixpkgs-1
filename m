From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] stdenv.mkDerivation: warn when overriding version without also overriding src
Date: Mon, 12 May 2025 18:58:40 +0000
Message-ID: <406535.rc2085275882@nixpkgs.nixlore.dev>
In-Reply-To: <406535.patch.77493367043c@nixpkgs.nixlore.dev>
References: <406535@nixpkgs.nixlore.dev> <406535.patch.77493367043c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406535#discussion_r2085275882
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -87,7 +87,33 @@ let
> [...]
> -      overrideAttrs = f0: makeDerivationExtensible (lib.extends (lib.toExtension f0) rattrs);
> +      overrideAttrs =
> +        f0:
> +        let
> +          extension = lib.toExtension f0;
> +          prev = rattrs args;
> +          thisOverlay = extension args prev;
> +          # warnForBadVersionOverride = (thisOverlay ? version && !(thisOverlay ? src));

When the predicate is this, a noop `overrideAttrs` (e.g. `hello.overrideAttrs (_: {}))`) still gets ~178 thunks added. Why?
