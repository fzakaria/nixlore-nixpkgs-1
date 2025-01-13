From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ejabberd: fix mod_matrix_gw
Date: Mon, 13 Jan 2025 03:01:19 +0000
Message-ID: <373257.rc1912619372@nixpkgs.nixlore.dev>
In-Reply-To: <373257.patch.82daa4a2a5af@nixpkgs.nixlore.dev>
References: <373257@nixpkgs.nixlore.dev> <373257.patch.82daa4a2a5af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373257#discussion_r1912619372
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/xmpp/ejabberd.nix b/nixos/tests/xmpp/ejabberd.nix
> @@ -275,9 +282,16 @@ import ../make-test-python.nix (
> [...]
> +                  key_name: MATRIX_KEY_NAME
> +                  key: MATRIX_SECRET
>              '';
>            };
>  
> +          systemd.services.ejabberd.serviceConfig.EnvironmentFile = pkgs.writeText "ejabberd.env" ''
> +            EJABBERD_MACRO_MATRIX_KEY_NAME=key1
> +            EJABBERD_MACRO_MATRIX_SECRET=SU4mu/j8b8A1i1EdyxIcKlFlrp+eSRBIlZwGyHP7Mfo=

This can be generated if static isn’t desired with `openssl pkey -in <(openssl genpkey -algorithm Ed25519) -outform DER | tail -c 32 | base64`
