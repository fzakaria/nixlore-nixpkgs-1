From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.spacy-models: fix model builds
Date: Sun, 16 Feb 2025 13:27:02 +0000
Message-ID: <356705.rc1957326573@nixpkgs.nixlore.dev>
In-Reply-To: <356705.patch.c019ccc81c3c@nixpkgs.nixlore.dev>
References: <356705@nixpkgs.nixlore.dev> <356705.patch.c019ccc81c3c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356705#discussion_r1957326573
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/spacy/models.nix b/pkgs/development/python-modules/spacy/models.nix
> @@ -40,19 +46,33 @@ let
> [...]
> +        ''
> +        + lib.optionalString (lang == "zh") ''
> +          # Uses numpy 2.x, while the rest of the dependencies still uses
> +          # numpy 1.x. Remove once all spaCy packages are updated for
> +          # numpy 2.x.
> +          cat meta.json
> +          substituteInPlace meta.json \
> +          --replace-fail "spacy-pkuseg>=1.0.0,<2.0.0" "spacy-pkuseg"

```suggestion
            --replace-fail "spacy-pkuseg>=1.0.0,<2.0.0" "spacy-pkuseg"
```
