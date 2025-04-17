From: "hoh" <hoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.unsloth: init at 2025.4.1
Date: Thu, 17 Apr 2025 13:06:29 +0000
Message-ID: <388735.rc2048899992@nixpkgs.nixlore.dev>
In-Reply-To: <388735.rc2048600178@nixpkgs.nixlore.dev>
References: <388735@nixpkgs.nixlore.dev> <388735.rc2048600178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388735#discussion_r2048899992
X-GitHub-Login: hoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cut-cross-entropy/default.nix b/pkgs/development/python-modules/cut-cross-entropy/default.nix
> @@ -0,0 +1,75 @@
> [...]
> +      withTransformers
> +      accelerate
> +      datasets
> +      huggingface_hub
> +      pandas
> +      fire
> +      tqdm
> +    ];

Thanks! Does this look correct ? I took the `lib.flatten` line from another library.
```
  optional-dependencies = {
    test = [
      pytest
      pytest-sugar
      setuptools
    ];
    transformers = [ transformers ];
    all =
      [
        transformers
        accelerate
        datasets
        huggingface_hub
        pandas
        fire
        tqdm
      ]
      ++ lib.optionals (!stdenv.isDarwin) [
        deepspeed
      ];
    dev = [
      build
      twine
      pre-commit
      pytest-xdist
    ] ++ lib.flatten (lib.attrValues (lib.filterAttrs (n: v: n != "dev") optional-dependencies));
  };
```
