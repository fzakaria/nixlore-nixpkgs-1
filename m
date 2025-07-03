From: "vaidas-shopify" <vaidas-shopify@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] percona-server_8_0: fix mysqld_safe.sh FIND_PROC resolution
Date: Thu, 03 Jul 2025 11:25:37 +0000
Message-ID: <421764.rc2182541175@nixpkgs.nixlore.dev>
In-Reply-To: <421764.rc2182105376@nixpkgs.nixlore.dev>
References: <421764@nixpkgs.nixlore.dev> <421764.rc2182105376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421764#discussion_r2182541175
X-GitHub-Login: vaidas-shopify
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/percona-server/8_0.nix b/pkgs/servers/sql/percona-server/8_0.nix
> @@ -121,6 +121,15 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    ];
>  
> +  # Due to sandbox restriction, ps command detection fails on darwin in mysqld_safe.sh.
> +  # As a workaround we set FIND_PROC here.
> +  # Due to complicated escaping, it cannot be done in cmakeFlags.
> +  preConfigure = lib.optionalString stdenv.hostPlatform.isDarwin ''
> +    cmakeFlagsArray+=(
> +      "-DFIND_PROC=ps -ef | grep -v mysqld_safe | grep -- \$MYSQLD | grep $PID > /dev/null"

Thanks for catching - fixed!
