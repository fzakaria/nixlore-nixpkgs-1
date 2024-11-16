From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] libpqxx: 7.7.5 -> 7.9.2
Date: Sat, 16 Nov 2024 16:08:20 +0000
Message-ID: <356414.rc1845024669@nixpkgs.nixlore.dev>
In-Reply-To: <356414.rc1844995470@nixpkgs.nixlore.dev>
References: <356414@nixpkgs.nixlore.dev> <356414.rc1844995470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356414#discussion_r1845024669
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libpqxx/package.nix b/pkgs/by-name/li/libpqxx/package.nix
> @@ -1,31 +1,54 @@
> [...]
>    };
>  
> -  nativeBuildInputs = [ python3 ];
> -  buildInputs = [ postgresql ];
> +  outputs = [
> +    "dev"
> +    "out"
> +  ];

It seems that both of them produce the same derivation, probably it's best to just remove it.

Nevermind, after removing `outputs` I get a bigger closure.
