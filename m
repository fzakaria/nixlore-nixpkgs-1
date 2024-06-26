From: "3noch" <3noch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: support NIX_SSL_CERT_FILE as an impureEnvVar
Date: Wed, 26 Jun 2024 18:15:41 +0000
Message-ID: <303307.rc1655334820@nixpkgs.nixlore.dev>
In-Reply-To: <303307.patch.911aa1440f40@nixpkgs.nixlore.dev>
References: <303307@nixpkgs.nixlore.dev> <303307.patch.911aa1440f40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303307#discussion_r1655334820
X-GitHub-Login: 3noch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/misc/cacert/setup-hook.sh b/pkgs/data/misc/cacert/setup-hook.sh
> @@ -1,7 +1,7 @@
> [...]
>  
>  # compatibility
>  #  - openssl
> -export SSL_CERT_FILE=@out@/etc/ssl/certs/ca-bundle.crt
> +export SSL_CERT_FILE="$NIX_SSL_CERT_FILE"
>  #  - Haskell x509-system
> -export SYSTEM_CERTIFICATE_PATH=@out@/etc/ssl/certs/ca-bundle.crt
> +export SYSTEM_CERTIFICATE_PATH="$NIX_SSL_CERT_FILE"

```suggestion
export SYSTEM_CERTIFICATE_PATH=$NIX_SSL_CERT_FILE
```
