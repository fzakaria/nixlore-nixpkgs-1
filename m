From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/acme: improve scalability - reduce superfluous unit activations
Date: Sun, 13 Jul 2025 00:32:54 +0000
Message-ID: <422076.rc2203035307@nixpkgs.nixlore.dev>
In-Reply-To: <422076.patch.2d0a48912550@nixpkgs.nixlore.dev>
References: <422076@nixpkgs.nixlore.dev> <422076.patch.2d0a48912550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422076#discussion_r2203035307
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/acme/caddy.nix b/nixos/tests/acme/caddy.nix
> @@ -85,33 +85,24 @@ in
> [...]
>  
> +      with subtest("Boot and start with selfsigned certificates"):
> +          caddy.start()
> +          caddy.wait_for_unit("caddy.service")
> +          check_issuer(caddy, fqdn, "minica")
> +          # Check that the web server has picked up the selfsigned cert
> +          check_connection(caddy, fqdn, minica=True)
> +

Again :+1: for optimising this around the acme vm.
