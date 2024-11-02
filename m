From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.xarray: 2024.09.0 -> 2024.10.0
Date: Sat, 02 Nov 2024 19:30:28 +0000
Message-ID: <353062.c2453104563@nixpkgs.nixlore.dev>
In-Reply-To: <353062@nixpkgs.nixlore.dev>
References: <353062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353062#issuecomment-2453104563
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the detailed nixpkgs-review report :). I'll add that the following packages are indeed regressions according to `hydra-check`:

```
python311Packages.dalle-mini
python311Packages.fastai
python311Packages.k-diffusion
python311Packages.llama-index-agent-openai
python311Packages.llama-index-cli
python311Packages.llama-index-core
python311Packages.llama-index-embeddings-huggingface
python311Packages.llama-index-embeddings-ollama
python311Packages.llama-index-embeddings-openai
python311Packages.llama-index-llms-openai
python311Packages.llama-index-program-openai
python311Packages.llama-index-readers-database
python311Packages.llama-index-readers-file
python311Packages.llama-index-readers-twitter
python311Packages.llama-index-vector-stores-postgres
python311Packages.llama-index-vector-stores-qdrant
python311Packages.multiscale-spatial-image
python311Packages.skrl
python311Packages.spacy
python311Packages.spacy-loggers
python311Packages.spacy-lookups-data
python311Packages.spacy-transformers
python311Packages.textacy
python311Packages.textnets
python311Packages.wandb
python311Packages.xarray-datatree
python312Packages.multiscale-spatial-image
python312Packages.xarray-datatree
```

Among the above, the direct dependencies of `xarray` are:

```
python311Packages.multiscale-spatial-image
python311Packages.xarray-datatree
python312Packages.multiscale-spatial-image
python312Packages.xarray-datatree
```

And `xarray-datatree` can be removed, see https://github.com/xarray-contrib/datatree/releases . And `multiscale-spatial-image` should accommodate to not require it. See https://github.com/spatial-image/multiscale-spatial-image/issues/93 and https://github.com/spatial-image/multiscale-spatial-image/pull/94 . Let's give them a few days to test https://github.com/spatial-image/multiscale-spatial-image/pull/94 .
