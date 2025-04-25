From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313Packages.gluonts: init at 0.16.1
Date: Fri, 25 Apr 2025 23:05:15 +0000
Message-ID: <397419.rc2060989486@nixpkgs.nixlore.dev>
In-Reply-To: <397419.patch.dabd1a06c16e@nixpkgs.nixlore.dev>
References: <397419@nixpkgs.nixlore.dev> <397419.patch.dabd1a06c16e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397419#discussion_r2060989486
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gluonts/default.nix b/pkgs/development/python-modules/gluonts/default.nix
> @@ -0,0 +1,107 @@
> [...]
> +    # requires `cpflows`, not in Nixpkgs
> +    "test/torch/model"
> +  ];
> +
> +  disabledTests = [
> +    # tries to access network
> +    "test_against_former_evaluator"
> +  ];

```suggestion
  ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
    # RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt to insert nil object from objects[1]
    "test_forecast"
  ];
```
