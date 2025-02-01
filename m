From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torcheval: init at 0.0.7
Date: Sat, 01 Feb 2025 00:00:29 +0000
Message-ID: <376129.rc1938106025@nixpkgs.nixlore.dev>
In-Reply-To: <376129.patch.72395f05c53e@nixpkgs.nixlore.dev>
References: <376129@nixpkgs.nixlore.dev> <376129.patch.72395f05c53e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376129#discussion_r1938106025
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torcheval/default.nix b/pkgs/development/python-modules/torcheval/default.nix
> @@ -0,0 +1,105 @@
> [...]
> +    # However, None and "none" appear twice in this test; The only missing case is "all".
> +    ./0001-sklearn-cm-normalize.patch
> +
> +    # sklearn's mean squared error requires naming `sample_weight` due to the asterisk in
> +    # mean_squared_error(y_true, y_pred, *, sample_weight=None, ...)
> +    #                                   ^^^
> +    ./0002-sklearn-mse-sample-weight.patch
> +  ];

Maybe using `substituteInPlace` would be better here.
