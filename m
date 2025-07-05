From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sentence-transformers: disable test that segfaults on Darwin
Date: Sat, 05 Jul 2025 21:49:37 +0000
Message-ID: <422742.rc2187771653@nixpkgs.nixlore.dev>
In-Reply-To: <422742.patch.2ae3d1aacf75@nixpkgs.nixlore.dev>
References: <422742@nixpkgs.nixlore.dev> <422742.patch.2ae3d1aacf75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422742#discussion_r2187771653
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sentence-transformers/default.nix b/pkgs/development/python-modules/sentence-transformers/default.nix
> @@ -101,23 +102,28 @@ buildPythonPackage rec {
> [...]
> +      "tests/test_model_card_data.py"
> +      "tests/test_multi_process.py"
> +      "tests/test_pretrained_stsb.py"
> +      "tests/test_sentence_transformer.py"
> +      "tests/test_train_stsb.py"
> +    ]
> +    ++ lib.optionals stdenv.hostPlatform.isDarwin [
> +      # Segment fault

```suggestion
      # Segmentation fault
```
(or `Segfault`).

Nit: feel free to ignore.
