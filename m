From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.spacy-models: fix model builds
Date: Tue, 17 Dec 2024 22:47:26 +0000
Message-ID: <356705.rc1889337473@nixpkgs.nixlore.dev>
In-Reply-To: <356705.patch.c019ccc81c3c@nixpkgs.nixlore.dev>
References: <356705@nixpkgs.nixlore.dev> <356705.patch.c019ccc81c3c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356705#discussion_r1889337473
X-GitHub-Login: SuperSandro2000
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

```suggestion
            --replace-fail "protobuf<3.21.0" "protobuf"
```
