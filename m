From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Package.ssort: init at 0.13.0
Date: Wed, 10 Jul 2024 16:31:15 +0000
Message-ID: <324722.rc1672626656@nixpkgs.nixlore.dev>
In-Reply-To: <324722.patch.df414b912eca@nixpkgs.nixlore.dev>
References: <324722@nixpkgs.nixlore.dev> <324722.patch.df414b912eca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324722#discussion_r1672626656
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ssort/default.nix b/pkgs/development/python-modules/ssort/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +    pyyaml
> +  ];
> +
> +  preCheck = ''
> +    substituteInPlace tests/test_executable.py \
> +      --replace-fail '["ssort"]' "['${placeholder "out"}/bin/ssort']" \
> +      --replace-fail '["ssort",' "['${placeholder "out"}/bin/ssort',"
> +  '';

Can we use `export PATH=$out/bin:$PATH` instead?
