From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] heimdal: 7.8.0 -> 7.8.0-unstable-2023-11-29, large cleanup
Date: Mon, 22 Jul 2024 13:25:50 +0000
Message-ID: <273807.rc1686551836@nixpkgs.nixlore.dev>
In-Reply-To: <273807.rc1686365109@nixpkgs.nixlore.dev>
References: <273807@nixpkgs.nixlore.dev> <273807.rc1686365109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273807#discussion_r1686551836
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/kerberos/heimdal.nix b/pkgs/development/libraries/kerberos/heimdal.nix
> @@ -1,63 +1,138 @@
> [...]
> +    ++ lib.optionals (withOpenLDAP) [ openldap ]
> +    ++ lib.optionals (withOpenSSL) [ openssl ]
> +    ++ lib.optionals (withSQLite3) [ sqlite ];
> +
> +  doCheck = true;
> +  nativeCheckInputs = [
> +    curl
> +    jdk

pr very welcome
