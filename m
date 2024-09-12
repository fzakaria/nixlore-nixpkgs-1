From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dogecoin: restore
Date: Thu, 12 Sep 2024 13:32:26 +0000
Message-ID: <341302.rc1756876026@nixpkgs.nixlore.dev>
In-Reply-To: <341302.patch.c256b5c6b3ee@nixpkgs.nixlore.dev>
References: <341302@nixpkgs.nixlore.dev> <341302.patch.c256b5c6b3ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341302#discussion_r1756876026
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/dogecoin/default.nix b/pkgs/applications/blockchains/dogecoin/default.nix
> @@ -0,0 +1,104 @@
> [...]
> +    ++ lib.optionals (!withUpnp) [ "--without-miniupnpc" ]
> +    ++ lib.optionals (!withUtils) [ "--without-utils" ]
> +    ++ lib.optionals (!withWallet) [ "--disable-wallet" ]
> +    ++ lib.optionals (!withZmq) [ "--disable-zmq" ];
> +
> +  enableParallelBuilding = true;
> +
> +  meta = with lib; {

Missing `meta.mainProgram`
