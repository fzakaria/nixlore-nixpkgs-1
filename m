From: "999eagle" <999eagle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pgbouncer: systemd support
Date: Thu, 15 Feb 2024 17:54:11 +0000
Message-ID: <285866.rc1491404096@nixpkgs.nixlore.dev>
In-Reply-To: <285866.rc1491397103@nixpkgs.nixlore.dev>
References: <285866@nixpkgs.nixlore.dev> <285866.rc1491397103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285866#discussion_r1491404096
X-GitHub-Login: 999eagle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/pgbouncer/default.nix b/pkgs/servers/sql/pgbouncer/default.nix
> @@ -10,8 +10,9 @@ stdenv.mkDerivation rec {
>    };
>  
>    nativeBuildInputs = [ pkg-config ];
> -  buildInputs = [ libevent openssl c-ares ];
> +  buildInputs = [ libevent openssl c-ares systemd ];
>    enableParallelBuilding = true;
> +  configureFlags = [ "--with-systemd" ];

Fixed
