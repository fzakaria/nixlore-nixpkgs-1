From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] open-webui: 0.3.21 -> 0.3.28
Date: Tue, 24 Sep 2024 00:57:25 +0000
Message-ID: <343205.rc1772394986@nixpkgs.nixlore.dev>
In-Reply-To: <343205.patch.1adf6de480f4@nixpkgs.nixlore.dev>
References: <343205@nixpkgs.nixlore.dev> <343205.patch.1adf6de480f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343205#discussion_r1772394986
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/colbert-ai/default.nix b/pkgs/development/python-modules/colbert-ai/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +    ninja
> +    scipy
> +    tqdm
> +    transformers
> +    ujson
> +    torch
> +    faiss
> +  ];

```suggestion
  ];
  
  optional-dependencies = {
    torch = [ torch ];
    faiss = [ faiss ];
  };
```
Please don't add optional-dependencies to dependencies.
https://github.com/stanford-futuredata/ColBERT/blob/85837b6af6f92bbdd13238fbaa6f99f2f073da8e/setup.py#L33-L36
