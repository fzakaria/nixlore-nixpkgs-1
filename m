From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sequoia-wot: init at 0.11.0
Date: Wed, 22 May 2024 12:18:48 +0000
Message-ID: <313490.rc1609847778@nixpkgs.nixlore.dev>
In-Reply-To: <313490.rc1608964482@nixpkgs.nixlore.dev>
References: <313490@nixpkgs.nixlore.dev> <313490.rc1608964482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313490#discussion_r1609847778
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/sequoia-wot/package.nix b/pkgs/by-name/se/sequoia-wot/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +    nettle
> +    openssl
> +    sqlite
> +  ];
> +
> +  buildFeatures = [ "sequoia-openpgp/default" ];
> +
> +  # Panic caused by accessing GNUPGHOME in https://gitlab.com/sequoia-pgp/sequoia-wot/-/blob/v0.11.0/tests/gpg.rs?ref_type=tags#L25

Locally, I tested adding `gnupg` to `nativeCheckInputs` (along with the `preCheck` you added) and it worked.
