From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.dgl: init at 1.1.3
Date: Tue, 18 Jun 2024 13:41:38 +0000
Message-ID: <319786.rc1644491682@nixpkgs.nixlore.dev>
In-Reply-To: <319786.patch.dc015d675fec@nixpkgs.nixlore.dev>
References: <319786@nixpkgs.nixlore.dev> <319786.patch.dc015d675fec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319786#discussion_r1644491682
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dgl/default.nix b/pkgs/development/python-modules/dgl/default.nix
> @@ -0,0 +1,261 @@
> [...]
> +      scikit-learn
> +      scipy
> +      tqdm
> +    ]
> +    ++ lib.optionals withTorch [ torch ]
> +    ++ lib.optionals withTensorflow [
> +      keras
> +      tensorflow

```suggestion
```
I don't think it requires either `torch` or `tensorflow`.
https://github.com/dmlc/dgl/blob/2a1ac588d5060908b8ff6dd71de5e13a51216fe2/python/setup.py#L222-L231

The user should be able to use `python3.withPackages (ps: with ps; [ dgl torch ])`
