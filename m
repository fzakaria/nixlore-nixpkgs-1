From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.standard-mailcap: init at 3.13.0
Date: Tue, 21 Jan 2025 01:17:34 +0000
Message-ID: <365443.rc1922952537@nixpkgs.nixlore.dev>
In-Reply-To: <365443.patch.d5e921608751@nixpkgs.nixlore.dev>
References: <365443@nixpkgs.nixlore.dev> <365443.patch.d5e921608751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365443#discussion_r1922952537
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/standard-mailcap/default.nix b/pkgs/development/python-modules/standard-mailcap/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    repo = "python-deadlib";
> +    tag = "v${version}";
> +    hash = "sha256-9mtQi5ufxP6xRonTrFC3oWFpWLbJraAmdQYozP3evgc=";
> +    sparseCheckout = [ "mailcap" ];
> +  };
> +  build-system = [ setuptools ];
> +  preBuild = "cd mailcap";
> +  nativeCheckInputs = [ pytestCheckHook ];

Could you add `pythonImportsCheck`?
