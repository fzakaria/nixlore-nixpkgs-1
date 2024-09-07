From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] OpenSSL maintenance 2024/09
Date: Sat, 07 Sep 2024 11:00:43 +0000
Message-ID: <339614.rc1748047764@nixpkgs.nixlore.dev>
In-Reply-To: <339614.patch.2cd1c935bbf5@nixpkgs.nixlore.dev>
References: <339614@nixpkgs.nixlore.dev> <339614.patch.2cd1c935bbf5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339614#discussion_r1748047764
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openssl/default.nix b/pkgs/development/libraries/openssl/default.nix
> @@ -24,7 +24,13 @@ let
> [...]
> +        let
> +          versionFixed = builtins.replaceStrings ["."] ["_"] version;
> +        in
> +          "https://github.com/openssl/openssl/releases/download/OpenSSL_${versionFixed}/openssl-${version}.tar.gz"
> +      else
> +        "https://github.com/openssl/openssl/releases/download/openssl-${version}/openssl-${version}.tar.gz";
>        inherit hash;
>      };

Can we not use `fetchFromGitHub` here? (Bootstrapping issues?)
