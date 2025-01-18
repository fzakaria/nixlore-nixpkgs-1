From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepsearch-glm: init at 1.0.0
Date: Sat, 18 Jan 2025 13:52:02 +0000
Message-ID: <374670.rc1921068372@nixpkgs.nixlore.dev>
In-Reply-To: <374670.patch.55400f8d3c63@nixpkgs.nixlore.dev>
References: <374670@nixpkgs.nixlore.dev> <374670.patch.55400f8d3c63@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374670#discussion_r1921068372
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/deepsearch-glm/default.nix b/pkgs/development/python-modules/deepsearch-glm/default.nix
> @@ -0,0 +1,104 @@
> [...]
> +    pcre2
> +    sentencepiece
> +    utf8cpp
> +    zlib
> +  ];
> +
> +  # Test suite insists on downloading models, data etc. from s3 bucket; so we
> +  # only check that import works here

```suggestion
  # Test suite insists on downloading models, data etc. from s3 bucket; so we
  # only check that import works here
  doCheck = false;

```
Please disable the checkPhase explicitly.
