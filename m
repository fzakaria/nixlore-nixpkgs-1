From: "joshheinrichs-shopify" <joshheinrichs-shopify@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] percona-server_8_0: fix compiling on darwin
Date: Fri, 09 May 2025 12:39:27 +0000
Message-ID: <401322.rc2081586625@nixpkgs.nixlore.dev>
In-Reply-To: <401322.rc2063189875@nixpkgs.nixlore.dev>
References: <401322@nixpkgs.nixlore.dev> <401322.rc2063189875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401322#discussion_r2081586625
X-GitHub-Login: joshheinrichs-shopify
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/percona-server/8_0.nix b/pkgs/servers/sql/percona-server/8_0.nix
> @@ -62,6 +62,11 @@ stdenv.mkDerivation (finalAttrs: {
>    ] ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [ rpcsvc-proto ];
>  
>    patches = [
> +    # adapted from mysql80's llvm 19 fixes
> +    ./libcpp-fixes.patch
> +    # https://github.com/percona/percona-server/pull/5537
> +    # https://github.com/Homebrew/homebrew-core/pull/204799
> +    ./ps-9641.patch

much better thank you 🙏
