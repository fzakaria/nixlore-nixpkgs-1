From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mealie: 2.7.1 -> 2.8.0; python3Packages.ingredient-parser-nlp: init at 2.0.0
Date: Sun, 13 Apr 2025 16:49:22 +0000
Message-ID: <392158.rc2041163454@nixpkgs.nixlore.dev>
In-Reply-To: <392158.patch.8974da030ab6@nixpkgs.nixlore.dev>
References: <392158@nixpkgs.nixlore.dev> <392158.patch.8974da030ab6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392158#discussion_r2041163454
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ingredient-parser-nlp/default.nix b/pkgs/development/python-modules/ingredient-parser-nlp/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +  ];
> +
> +  pythonImportsCheck = [
> +    "ingredient_parser"
> +  ];
> +
> +  # Needed for tests
> +  env.NLTK_DATA = nltk-data.averaged_perceptron_tagger_eng;

Nit: if it's only needed for tests, it probably should be set in `preCheck`:

```suggestion
  preCheck = ''
    export NLTK_DATA=${nltk-data.averaged_perceptron_tagger_eng}
  '';
