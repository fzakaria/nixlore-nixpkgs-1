From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313Packages.pyheos: 1.0.4 -> 1.0.5
Date: Fri, 11 Apr 2025 00:52:54 +0000
Message-ID: <397525.rc2038639096@nixpkgs.nixlore.dev>
In-Reply-To: <397525.patch.26c3976a6218@nixpkgs.nixlore.dev>
References: <397525@nixpkgs.nixlore.dev> <397525.patch.26c3976a6218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397525#discussion_r2038639096
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyheos/default.nix b/pkgs/development/python-modules/pyheos/default.nix
> @@ -28,10 +29,17 @@ buildPythonPackage rec {
> [...]
> +    [
> +      # accesses network
> +      "test_connect_timeout"
> +    ]
> +    ++ lib.optionals stdenv.hostPlatform.isDarwin [
> +      # OSError: could not bind on any address out of [('127.0.0.2', 1255)]
> +      "test_failover"
> +    ];

Wait, isn't __darwinAllowLocalNetworking supposed to fix exactly this?
