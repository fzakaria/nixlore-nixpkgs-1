From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/dovecot: 2.3.21.1 -> 2.4.0
Date: Mon, 17 Mar 2025 19:01:16 +0000
Message-ID: <388463.rc1999440126@nixpkgs.nixlore.dev>
In-Reply-To: <388463.patch.0f3e6037500c@nixpkgs.nixlore.dev>
References: <388463@nixpkgs.nixlore.dev> <388463.patch.0f3e6037500c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388463#discussion_r1999440126
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dovecot/generic.nix b/pkgs/by-name/do/dovecot/generic.nix
> @@ -103,10 +112,15 @@ stdenv.mkDerivation rec {
> [...]
> +    ''
> +    + lib.optionalString (lib.versions.majorMinor version == "2.3") ''
>        # DES-encrypted passwords are not supported by NixPkgs anymore
>        sed '/test_password_scheme("CRYPT"/d' -i src/auth/test-libpassword.c
>      ''
> +    + lib.optionalString (lib.versions.majorMinor version == "2.4") ''
> +      # DES-encrypted passwords are not supported by NixPkgs anymore
> +      sed '/test_password_scheme("CRYPT"/d' -i src/lib-auth/test-password-scheme.c

We cannot use substituteInPlace here?
