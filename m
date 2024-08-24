From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dnsmasq: remove deprecated option "extraConfig"
Date: Sat, 24 Aug 2024 23:58:55 +0000
Message-ID: <335957.rc1730174888@nixpkgs.nixlore.dev>
In-Reply-To: <335957.patch.bd326c2ffdb5@nixpkgs.nixlore.dev>
References: <335957@nixpkgs.nixlore.dev> <335957.patch.bd326c2ffdb5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335957#discussion_r1730174888
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nixops-dns.nix b/nixos/modules/services/networking/nixops-dns.nix
> @@ -68,10 +68,10 @@ in
> [...]
>        ];
> -      extraConfig = ''
> -        bind-interfaces
> -        listen-address=127.0.0.1
> -      '';
> +      settings = {
> +        bind-interfaces = true;
> +        listen-address="127.0.0.1";

```suggestion
        listen-address = "127.0.0.1";
```
