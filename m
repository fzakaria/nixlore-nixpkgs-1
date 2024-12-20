From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.spacy-models: fix model builds
Date: Fri, 20 Dec 2024 07:34:22 +0000
Message-ID: <356705.rc1893575055@nixpkgs.nixlore.dev>
In-Reply-To: <356705.rc1889337473@nixpkgs.nixlore.dev>
References: <356705@nixpkgs.nixlore.dev> <356705.rc1889337473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356705#discussion_r1893575055
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/spacy/models.nix b/pkgs/development/python-modules/spacy/models.nix
> @@ -40,19 +46,33 @@ let
> [...]
> -      postPatch = lib.optionalString requires-protobuf ''
> -        substituteInPlace meta.json \
> -          --replace "protobuf<3.21.0" "protobuf"
> -      '';
> +      postPatch =
> +        lib.optionalString requires-protobuf ''
> +          substituteInPlace meta.json \
> +            --replace "protobuf<3.21.0" "protobuf"

Fixed.
