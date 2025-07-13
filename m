From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/acme: improve scalability - reduce superfluous unit activations
Date: Sun, 13 Jul 2025 00:10:57 +0000
Message-ID: <422076.rc2203031029@nixpkgs.nixlore.dev>
In-Reply-To: <422076.patch.2d0a48912550@nixpkgs.nixlore.dev>
References: <422076@nixpkgs.nixlore.dev> <422076.patch.2d0a48912550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422076#discussion_r2203031029
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/acme/http01-builtin.nix b/nixos/tests/acme/http01-builtin.nix
> @@ -202,58 +220,101 @@ in
> [...]
> +          builtin.succeed("systemctl stop renew-triggered.target")
> +          switch_to(builtin, "csr")
> +          builtin.wait_for_unit("renew-triggered.target")
> +
> +          check_issuer(builtin, cert, "pebble")
>  
>        with subtest("Generate self-signed certs"):
> +          acme.shutdown()

That's a good solution. :+1:
