From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdm: 2.25.5 -> 2.25.9
Date: Sun, 15 Jun 2025 15:47:39 +0000
Message-ID: <416496.rc2148343053@nixpkgs.nixlore.dev>
In-Reply-To: <416496.patch.ef61e3beb821@nixpkgs.nixlore.dev>
References: <416496@nixpkgs.nixlore.dev> <416496.patch.ef61e3beb821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416496#discussion_r2148343053
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pd/pdm/package.nix b/pkgs/by-name/pd/pdm/package.nix
> @@ -74,7 +77,8 @@ python.pkgs.buildPythonApplication rec {
>        id
>        virtualenv
>      ]
> -    ++ httpx.optional-dependencies.socks;
> +    ++ httpx.optional-dependencies.socks
> +    ++ optional-dependencies.msgpack;

`optional-dependencies` should not be added to `dependencies`.
If needed for tests, please add it to `nativeCheckInputs` instead.
