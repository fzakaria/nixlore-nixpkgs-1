From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fernglas: init at 0.2.1
Date: Wed, 20 Mar 2024 09:54:26 +0000
Message-ID: <297416.rc1531785530@nixpkgs.nixlore.dev>
In-Reply-To: <297416.patch.a9a37884b41e@nixpkgs.nixlore.dev>
References: <297416@nixpkgs.nixlore.dev> <297416.patch.a9a37884b41e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297416#discussion_r1531785530
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fe/fernglas/package.nix b/pkgs/by-name/fe/fernglas/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +  ];
> +
> +  preBuild = ''
> +    python3 contrib/print_communities.py $nlnog_communities/communities | jq . > src/communities.json
> +
> +    pushd frontend
> +
> +    export HOME=/tmp

https://nixos.org/manual/nix/stable/command-ref/env-common#env-TMPDIR

on non sandbox env's it can be different

edit: comment is that hard coded value shouldn't be used
