From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] acme: Add csr option
Date: Sun, 02 Feb 2025 20:01:17 +0000
Message-ID: <376334.rc1938566587@nixpkgs.nixlore.dev>
In-Reply-To: <376334.patch.754412b4ae61@nixpkgs.nixlore.dev>
References: <376334@nixpkgs.nixlore.dev> <376334.patch.754412b4ae61@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376334#discussion_r1938566587
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/acme/default.nix b/nixos/modules/security/acme/default.nix
> @@ -227,12 +227,11 @@ let
> [...]
> -      "-d" data.domain
>        "--email" data.email
> -      "--key-type" data.keyType
>      ] ++ protocolOpts
>        ++ lib.optionals (acmeServer != null) [ "--server" acmeServer ]
> -      ++ lib.concatMap (name: [ "-d" name ]) extraDomains
> +      ++ lib.optionals (data.csr != null) [ "--csr" data.csr ]
> +      ++ lib.optionals (data.csr == null) [ "--key-type" data.keyType "-d" data.domain ] ++ lib.concatMap (name: [ "-d" name ]) extraDomains

Could you split these two conditionals please?
```suggestion
      ++ lib.optionals (data.csr == null) [ "--key-type" data.keyType "-d" data.domain ]
      ++ lib.concatMap (name: [ "-d" name ]) extraDomains
```
