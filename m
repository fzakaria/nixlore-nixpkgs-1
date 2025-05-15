From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] stdenv.mkDerivation: warn when overriding version without also overriding src
Date: Thu, 15 May 2025 17:06:50 +0000
Message-ID: <406535.rc2091634674@nixpkgs.nixlore.dev>
In-Reply-To: <406535.patch.77493367043c@nixpkgs.nixlore.dev>
References: <406535@nixpkgs.nixlore.dev> <406535.patch.77493367043c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406535#discussion_r2091634674
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -87,7 +87,46 @@ let
> [...]
> +                );
> +                pname = args.pname or "<unknown name>";
> +                version = args.version or "<unknown version>";
> +                pos = builtins.unsafeGetAttrPos "version" thisOverlay;
> +              in
> +              lib.warnIf warnForBadVersionOverride ''
> +                ${
> +                  args.name or "${pname}-${version}"

Could probably replace this with *just* `args.name`, given all drvs have to have a name? IDK what I was thinking here.
