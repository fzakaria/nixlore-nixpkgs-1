From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] python312Packages.langchain: 0.2.9 -> 0.2.14
Date: Sun, 18 Aug 2024 12:10:56 +0000
Message-ID: <334715.rc1720962679@nixpkgs.nixlore.dev>
In-Reply-To: <334715.patch.e411b4d397c2@nixpkgs.nixlore.dev>
References: <334715@nixpkgs.nixlore.dev> <334715.patch.e411b4d397c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334715#discussion_r1720962679
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/langgraph-checkpoint-sqlite/default.nix b/pkgs/development/python-modules/langgraph-checkpoint-sqlite/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +  build-system = [ poetry-core ];
> +
> +  dependencies = [ langgraph-checkpoint ];
> +
> +  pythonImportsCheck = [ "langgraph.checkpoint.sqlite" ];
> +
> +  nativeCheckInputs = [
> +    aiosqlite

`aiosqlite` should go to `dependencies`.
https://github.com/langchain-ai/langgraph/blob/d9adebed846e4e822106fbde7ce33e444dcecf06/libs/checkpoint-sqlite/pyproject.toml#L11-L14
