From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/acme: improve scalability - reduce superfluous unit activations
Date: Sun, 06 Jul 2025 11:26:09 +0000
Message-ID: <422076.rc2188197251@nixpkgs.nixlore.dev>
In-Reply-To: <422076.patch.98ecc9035d67@nixpkgs.nixlore.dev>
References: <422076@nixpkgs.nixlore.dev> <422076.patch.98ecc9035d67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422076#discussion_r2188197251
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/acme/default.nix b/nixos/modules/security/acme/default.nix
> @@ -365,67 +365,103 @@ let
> [...]
> +          RemainAfterExit = true;
> +
>            StateDirectory = "acme/${cert}";
>  
>            BindPaths = [
>              "/var/lib/acme/.minica:/tmp/ca"
> -            "/var/lib/acme/${cert}:/tmp/${keyName}"
> +            "/var/lib/acme/${cert}:/tmp/out"

Why change the output directory mount? Using keyName means the directory is mounted where minica outputs the certs. It saves a few copy operations later on (L424-431)
