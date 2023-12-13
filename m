From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tectonic, biber-for-tectonic: wrap tectonic with biber-2.17, fix #88067
Date: Wed, 13 Dec 2023 12:52:22 +0000
Message-ID: <273740.rc1425313260@nixpkgs.nixlore.dev>
In-Reply-To: <273740.rc1425306013@nixpkgs.nixlore.dev>
References: <273740@nixpkgs.nixlore.dev> <273740.rc1425306013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273740#discussion_r1425313260
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/biber/versions.nix b/pkgs/tools/typesetting/biber/versions.nix
> @@ -0,0 +1,30 @@
> [...]
> +  biber-for-tectonic = let version = "2.17"; in (
> +    biber.override {
> +      ## this is necessary, otherwise wrong `meta.name`
> +      texlive.pkgs.biber.texsource = {
> +        inherit version;
> +        inherit (biber) pname meta;
> +      };
> +    }

> It is necessary to first override the `version` data here, which is passed to `buildPerlModule`, and then passed to `mkDerivation`. If we simply do `biber.overrideAttrs` the resulting package name will be wrong (`perl5.38.0-biber-2.19` instead of `2.17`), since it has already been preprocessed by `buildPerlModule`.

All of this ideally should be added to the comment above.
