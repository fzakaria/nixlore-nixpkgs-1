From: "3noch" <3noch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: support NIX_SSL_CERT_FILE as an impureEnvVar
Date: Wed, 26 Jun 2024 18:15:05 +0000
Message-ID: <303307.rc1655334250@nixpkgs.nixlore.dev>
In-Reply-To: <303307.patch.911aa1440f40@nixpkgs.nixlore.dev>
References: <303307@nixpkgs.nixlore.dev> <303307.patch.911aa1440f40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303307#discussion_r1655334250
X-GitHub-Login: 3noch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/go/module.nix b/pkgs/build-support/go/module.nix
> @@ -114,6 +114,7 @@ let
>          exit 10
>        fi
>  
> +      export GIT_SSL_CAINFO="''${NIX_SSL_CERT_FILE}"

```suggestion
      export GIT_SSL_CAINFO=$NIX_SSL_CERT_FILE
```
